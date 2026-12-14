FROM node:26.15.0

RUN apt-get update && apt-get install -y \
  curl \
  tmux \
  locales \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/* \
  && localedef -i ja_JP -c -f UTF-8 -A /usr/share/locale/locale.alias ja_JP.UTF-8

ENV LANG=ja_JP.UTF-8
ENV TZ=Asia/Tokyo

WORKDIR /app
RUN npm install --global yarn@1.22.22 --no-audit --no-fund
COPY . /app
CMD ["sh", "run.sh"]