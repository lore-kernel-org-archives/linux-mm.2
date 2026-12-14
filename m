Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E09AC606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RH1Lo25y
Received: by kanga.kvack.org (Postfix)
	id 06F146B05CA; Mon, 14 Dec 2026 13:27:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0463C6B05CB; Mon, 14 Dec 2026 13:27:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9F1A6B05CC; Mon, 14 Dec 2026 13:27:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C5A6A6B05CA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:27:27 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5BBDC14047B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:27:27 +0000 (UTC)
X-FDA: 85543421334.21.ACF42A2
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	by imf25.hostedemail.com (Postfix) with ESMTP id 7D8FDA000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:27:25 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RH1Lo25y;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272845;
	b=Uie18QdcJdkMWUQ3AS99rGBLI6NAc7HX46f64HOXRx2jXrdENf+PZxL1IUtNP1ceXk/VRN
	HVq63UE7oCHdjSM32K32aWHR4ZlMOOrR7Q0P3VPoQyHKxuvaSKUqMWifaXjx0vHnN+iWzk
	YXcgum2ABWOKNkJBOI2v4cJVIdKfiP0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272845;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
	b=SNSwvMaFIPIxQhgd9cSpXws5wjs9ybzHq0JZq9OXwVSCNqiYbza39tjB5ESzq8/CsaIILD
	hpyCCO7yxvpOic+7rGbtjhP095qxPCJI4LLWjpxrhB6hbp7OjIB1XnB/yVX6F8LoGgvKzW
	GuaykoqolFVJsXEx6GK2sGcaZRpgNzs=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RH1Lo25y;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so25432215ad.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272844; x=1797877644; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=RH1Lo25yBzV9khJYHAaqx/pwJyXvtv3tX0FH1FQQe+NtdlumkK8iA1keRK6fOwT4Go
         h5iXKgvrkSibk5RV9fX7yis+OFbav+yVCXrrh7sno6hhK+7J7+dSYcmkgS0Y7X/XQtcH
         GfPnmrjngGlsUqQ9tw9d0etYjEJXcNdUMwJXUIG9Ihz09LiiD2qkUd2RSHp/qaeXYnUc
         +TksaMCerlqoioZckrgPA6s1zEPkp/+/OMx7WfpkrfKv8F+kLOGdzzKTnYabDsEp46gP
         sIn4sKN5tYe0Mq9dStjIgXyoijd8/y5OE/H7aYpKJkt3hiuOVUREJM2WusFufH/2tNsQ
         yUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272844; x=1797877644;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fhn0t45m1uP5zGpiogvuK//4sCal3Ec6S5/ABkDKiY=;
        b=WI7gR8ewz9uPWLHEDA/kITG7D8RRed7NXEiCtwIbM89Cn5cmr3ZqbFljwgTN2BQMdp
         lsu3RHHPQQrX+fCG0BTSpjS7Me3aMPy1JoN64SdFS21XLw327j5Pr4geL4Jj8vWEfHSX
         j+u5FRqw+KRqtDzhY4AS9CclxbccNNWDmZcEDeMIyzs2z3POnmWIhqNpjYNA5J/ir6OY
         +g9o6IAz9pBuRPi3Vm4Dz0kZiUPpOujCoLSwPIpkV7L4AB9TdfYnzBJLoEcJGjULV67O
         fYAA4pR0GyxiPu2BWcLxwcNWzIA1cJNNi/8QPDBYXUyaxTpGpK2w3xv7TrHA2CP4owoc
         FXVQ==
X-Forwarded-Encrypted: i=1; AL+hErGkfP+0PYGN7NhosciE8ZiywQ8lmf6EBXVQVluxv7EqNMZKqkiPixm5jUbrLRNX5vSYQVXHJtRFeA==@kvack.org
X-Gm-Message-State: APuU4Z+kBb0c5wl2ZO3NSxjfXoC+RKSpwymp0aSS74iT+aYDKdpCGnLJ
	86NVatW+m63h+XQEOxEL/sGEPSk6KN0UMaC8fbRtKucmg+K1b13+H26M
X-Gm-Gg: AZFdTZeq2OegferYagQoHam2acZ+duLpVapFA8SZqqJbQrIVHieQgMcP3yPT4IQKIE5
	i3BbgXywJy5LIJSzrulLSn4lKYIhJkvRdJrL8qxwX5sGN3iJLBsTVH/D9qkl4YMxlKPLYr/iq5F
	CWAPTqIMM7opb4WnfIN9KrvdFIa+tXnyX2Q3SLkTnTbNW9wlVsztINNaV4cds9UaX41FRT+9kGH
	ciNecyePl/0IGd5EZDgARjnS53o+VGTQKLh/7ocv0xgIXd7NRu+GVuiKBT3HrNHYvi/73Nk7Dvk
	2qIyqxXB4qJ5HUfPkN0pIHfxYeYu1S/s+tzTG0vlimKZT7KsKeyjuB/PHOvhPeaVUrVBVf4Y3as
	6j6yNdQDwmClA6+5r0stxKSmUZ8NZW7g2fKJr8bsC5VaEHFJvYs5q9kMHYEPKwwZ3oD02sgDtpi
	ua+F+PtA/ibpY0DcBjBjdlKt/iX8/hYa8vSyweGHgMUjZ46RA3TgBwu8rVo80lZHPxoQU9/pY7J
	SgLuSV4iekbh2xTUX8ia9XqZGyFvjeN5ZyQxavfFZwYjtfW5ol+W6zQJhDYcHfJcgfil7Ad0x4Z
	fSfTghb2kiE0v738HrlAnXTFOQ359GBXyZkr+K0QCbkc/yDAlsWEUL/2vb91o1vEQIG4sREEXDi
	POwfkLy7MJlDrweHSnW5H3AMVOlL1T36ivJ6JGFaHNeukX49kPIHP0nbrkpoumkfHHqBhaGREjK
	RFWiN9MLQ=
X-Received: by 2002:a05:6a20:431c:b0:41d:bb2:654 with SMTP id adf61e73a8af0-4234181518amr6165535637.43.1797272844141;
        Mon, 14 Dec 2026 10:27:24 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] mm/damon/core: apply damos core filter in
 __damos_valid_target()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156930.101.11108558616599302603.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-3-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-3-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: bdkrtpggprwb8uqs3sfc15jzj5f6oohw
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 7D8FDA000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797272845-487635
X-HE-Meta: U2FsdGVkX19dAqUyzSjn+qNPMr3RZZhikb8mUHRIYUI0iA53DJbCMjb1Cm5C49RjX8MrIAwIa0CMQe1WpLMRFtR9k9grUf5GrLUnaly8cNGcw8ri5WVVJhFF7wCOBy7f4Zgvd9BU/g9CCOVkBmkiQ+6KKJnLhLYWsScx+7C/afwTZ81yG6bYcjvKJ7juwOTIaMkzf0nLM/+IN/AinEi/r8Mt17cU6MpqmQccdeHlfPO7lisi/uzbcu6XBJLGAs40aL+yJl8FwyBMy9HbCZOktwhLAeeEKrRg+IjZdHdN8/o2ih92+yZtcoq/u/XVTgAi/IZ9G5JA0aAD7IbvfbR9maJz2vCBH6aev4xnNQl2zVs7kXFsdIVZyWVY+TonSFZuH4ZzFiqBZKtgUef4Ry1wMwcMmr9d5hQ6oGvt+b5cDWxqBPjp1Yk2NU7FkzW5x1KLMqLXRoShZHK1ol1Hfu7XexWcU7S+0SuYObN6ztwaQdGEODCtMItnSpMsEo/XIgHBwrJoSbYL+dNI817+23kVcIH9ikhMmyTe98OWwDJ3D+4eBamukpL06M0VzJx2hN8NqWeENz+cYeP8E2Iaf4No6XnQBwrGJtbXQExwGHroPSsE/JtW3Bb36oBEWGkecoTCffsfWRRLcjMhBPbdUJoV8MAd8xDwQBp0w2hrlAnBHKoMDLzlHMFbtGJlRCljmSNPCEGQPluSdqlZjs6vx2Bi44m8ZQ8UUN619KHiobv8+GLY+BPfh8RySzdD5FaHSCgKu9ALywr71m7zjSmLq4u6t7f+CAOrqwjv6zCoYL9Yl6gRUiHcEox6t3myYRroGb890aB7cfhHsfvZSgO1X1jt8H6/NwzCe+u3Necebu4CMBXs8BCi4g2XrpIfjAOLCQWloA0ajLgdMa1/jZtJ1BZCENdacTPgDyJK2C5RK/zU63bv/isPV8iIwsE0Y8Jz9+TN42G6ybRsBdv6W8InZqE
 QMDxeCan
 hJVlwkFkb6G+53Z3Z4Z1PJZBjXFmM+IQ6NRcGEubbXmwt/i7KX8scRv4FQekq/FGhG97NgELW6Ww/nKqxvnKuhiFU3ssKtvhO4VZ+H6kWqWGo0Z50jJQ0YcKL0X1jiFoSbXxUfct8lRvwZJ7VfOxzo4tWtKOe38qcO530LXlYutqxLyRkEF0eWopegGXlpu5MlPiGGiEn9nVxEafJGyBrUvKgFYB3WAsBntk6f3dNp6n+ArX4z/J+XQwszIamYIJsrrCxl8hlAmaMwtuO6fc4iJGbc4NF2lCK7yQCyJTlqxu8XX0J5E5YRw0Pno/MHzTOmEzl+dURk9qCp7HgxIznHKICcFsMQd0F4LXK4Ce+IwLwrKVEKH95JgijA3r6Vw0rSM7pDxTcH9ii6ABP2sgniVLIpEiOgExhmOJEOhbbIHtWSXZ0IeMaPQVHRfH0WftuupwTdhLXA54v4fRI2jefCZjHKUtZI+Md/nH9rkgIWvj3ZT8ZVQ6xE2hLuoPG1FVHMQHxEDxAwWvl/4d24LDu6t482duKB96LZYxsj5RKRyY8I4fYwfdImC4fsDazXxtccT1ZfkmN4HDP6Ab8kb6VVVhQVB0GvWMq7P1ZJqixq80d+5Jc4HtmAiSZ7IwOLoLQFFP1dj0PEZfyQ0ErkvTu6GxvC3T2dtAEMh93B14oU3qUw5R4K2CWvk4RIEzU00SUV55kZHgbOvgfah1NsKkW2fRYXemsMCfSKpHMdsK+x2bbUbXhmTmmTCIsJ1AdrHiaf4iC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Fri, 04 Dec 2026 15:46:34 -0800 SJ Park wrote:

> Handle core filters and damos_access_pattern together in the central
> region selection function, __damos_valid_target().

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

