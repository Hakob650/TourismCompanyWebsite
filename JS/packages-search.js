const searchForm = document.getElementById('package-search-form');
const searchInput = document.getElementById('search-pkg');
const packagesList = document.getElementById('packages-list');
const packageCards = Array.from(packagesList.querySelectorAll('article'));
const pagination = document.getElementById('packages-pagination');
const notFoundMessage = document.getElementById('package-not-found-message');
const notFoundQuery = document.getElementById('not-found-query');

function filterPackages(query) {
    const normalizedQuery = query.trim().toLowerCase();
    let visibleCount = 0;

    packageCards.forEach((card) => {
        const matches = normalizedQuery === '' ||
            card.textContent.toLowerCase().includes(normalizedQuery);
        card.hidden = !matches;
        if (matches) {
            visibleCount += 1;
        }
    });

    pagination.hidden = visibleCount === 0;
    notFoundMessage.hidden = normalizedQuery === '' || visibleCount !== 0;
    if (!notFoundMessage.hidden) {
        notFoundQuery.textContent = query.trim();
    }
    return visibleCount;
}

searchForm.addEventListener('submit', (event) => {
    event.preventDefault();
    const query = searchInput.value;

    filterPackages(query);
});

searchForm.addEventListener('reset', () => {
    window.setTimeout(() => filterPackages(''), 0);
});

const initialQuery = new URL(window.location.href).searchParams.get('search-pkg') || '';
searchInput.value = initialQuery;
filterPackages(initialQuery);
