# PrinceTravels

A Django-powered travel booking platform inspired by modern travel agency websites.

## Features
- Responsive destination and tour catalogue
- Search and destination filters
- Customer registration, login and profile
- Booking requests and customer booking dashboard
- Cancellation requests routed to admin review
- Payment integration scaffolding for Razorpay (requires merchant credentials)
- Reviews, travel journal/blog and contact enquiries
- Django admin management for content and booking operations
- PostgreSQL-ready settings and Render deployment

## Deployment
The application is packaged in `princetravels-source.tar.gz`. The root Dockerfile extracts the source and starts Django.

Set the Render environment variables:
- `SECRET_KEY`: long random secret
- `DEBUG`: `False`
- `SITE_NAME`: `PrinceTravels`
- `DATABASE_URL`: PostgreSQL connection URL
- `DJANGO_SUPERUSER_USERNAME`, `DJANGO_SUPERUSER_EMAIL`, `DJANGO_SUPERUSER_PASSWORD`: optional admin bootstrap (password must be at least 12 characters)
- `RAZORPAY_KEY_ID`, `RAZORPAY_KEY_SECRET`, `RAZORPAY_WEBHOOK_SECRET`: optional, only after merchant onboarding

The initial seed command populates editable demo destinations, tours and blog entries. Replace them with verified products, prices, policies and licensed imagery before taking real bookings.

## Important
The platform does not have live flight/hotel inventory connections. Payments must be tested in Razorpay test mode before production. Cancellation requests are reviewed by admins; refunds are not automated. Configure persistent media storage and backups before uploading customer documents or running production operations.
