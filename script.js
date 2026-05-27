// Live Clock Update
function updateTime() {
    const now = new Date();
    const options = { 
        hour: '2-digit', 
        minute: '2-digit', 
        second: '2-digit',
        hour12: true,
        timeZoneName: 'short'
    };
    const timeString = now.toLocaleTimeString('en-US', options);
    const timeElement = document.getElementById('liveTime');
    if (timeElement) {
        timeElement.textContent = timeString;
    }
}
setInterval(updateTime, 1000);
updateTime();

// Fade-in animation on page load
window.addEventListener('DOMContentLoaded', () => {
    const card = document.querySelector('.card');
    if(card) {
        card.style.opacity = '0';
        card.style.transform = 'translateY(25px)';
        setTimeout(() => {
            card.style.transition = 'all 0.6s ease-out';
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, 100);
    }
    console.log('🚀 Personal Portfolio Loaded - Welcome Wong Choon Kiat!');
});