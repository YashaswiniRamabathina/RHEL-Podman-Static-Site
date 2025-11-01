FROM registry.access.redhat.com/ubi9/ubi-minimal



# 1. Install NGINX

RUN microdnf update && microdnf install nginx -y && microdnf clean all



# 2. DELETE the default content from the RHEL web root

RUN rm -rf /var/www/html/*



# 3. COPY your custom files from the current folder (.) 

#    to the RHEL web root (THE FINAL DESTINATION)

COPY . /var/www/html/



# 4. Configure Networking and Startup

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

