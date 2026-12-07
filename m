Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 368AC606A335
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=NPlc49VE
Received: by kanga.kvack.org (Postfix)
	id 436FF6B05B5; Mon,  7 Dec 2026 10:25:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E7676B05DA; Mon,  7 Dec 2026 10:25:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FD4F6B05C5; Mon,  7 Dec 2026 10:25:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A4A376B05DA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:25:16 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 24039A09DF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:25:16 +0000 (UTC)
X-FDA: 85517560632.17.9A25F96
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	by imf24.hostedemail.com (Postfix) with ESMTP id E6FE0180008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:25:13 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=NPlc49VE;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.47 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657114;
	b=bs5+RbgIoFZVT9/shXf27CLAZPMdWpxhT6mTfn4ybD7CUD3Tu7OGKTY9oMKi5usFELnDRF
	iQQGS2NUkn+x3lYQ4QAvfMMGQQsf2Stju4+6oT9ttF2J+Yd47ADnCGSSEq6nIssPVPXsGZ
	eyTxtkDgC1kvQZjHHRZi8WZb7ZEu6y8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657114;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=64VfIBW93m+x34lUYKcfWS6ikb2W1C6dSRNYmmlsnaE=;
	b=lnJ+XJp9pNE7fuFC9l/3WO7oQUFwwP/QbTJzszWoOpkTiVRBsW4whq7ZgyYkVphhRoTNaH
	lQEfLPF48Z8h+z5iAcP4CJogHCcgfg02pkyDxEb8Ce6IH3hoBmHkb8jkSl5vk+j2EKy0aY
	JBnu6mu2etCgiOwqt0IZppzyqglKNAg=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=NPlc49VE;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.47 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c54840de9ddso299510866b.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 07:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796657107; x=1797261907; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=64VfIBW93m+x34lUYKcfWS6ikb2W1C6dSRNYmmlsnaE=;
        b=NPlc49VEfvmSZ22e+fVAWQg51T1jc5pfbpT095iMujyoiOPl2wdlsjiCh2uyxmmWvJ
         J18ffESFm0nVLNgadRA7PRSoqDZc7U4he//AGLwRUj0maHZuVS882N3E1CzBBu7raVB0
         XfQeYnv9I4i/TYNgIGUk41GBQQiCnZCGd+hHk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657107; x=1797261907;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=64VfIBW93m+x34lUYKcfWS6ikb2W1C6dSRNYmmlsnaE=;
        b=S6OcprAB63Zldi8u6pkp16+ekEq9pvYkGTZSFeSyhGdGa/NglZJ5/71capd0wzb7ui
         3Y+hoYIZxhR5/Wm31Hl32GFw2EXfxbdavUUWdeMa9vpf8hkHhyI+m5mibrvLz33JRYT2
         W1jgc8o5iwsnCdsVSP2PYW0MqVRr6nFV9BUisv3XfE9srXDS5ngOIWxkrSf/WuSU1JSs
         jF+uOomI2GwD/7Qg6MugN7JPvE+MOtd2pvPd4NwyDGmUtU0Ngs88wTGsPDvSmNgsqQgp
         P30HJOUD5XSjTaE+ZfOi40h2ihtYsiUKpdTTiZmxxkOS7nGkouJR9IDTcIxBIPzx5xJg
         jhFg==
X-Forwarded-Encrypted: i=1; AL+hErFjsl6UupUo5T7G6Uuu+7gaHqK5a0ojR9x2hxh/TjnPVXV+Pg27OrqMGHKlvKp6OPiFJYp6UgWYCQ==@kvack.org
X-Gm-Message-State: APuU4Z9f7xA7Y48sIfCn31goOvop7Fokqnmso79op6LHDydXg53IXzmT
	uFbtmN7iPeTCvkIrigI13pEN+R5g3FEPk01jfaXKiepYE3+xafVqw6maAxSKyy/tn5WCMubxxKw
	wclyuYJY=
X-Gm-Gg: AZFdTZejL6Xo6g1/D02YYiegvX6OBGYObPSFD2ymsLEhCbA7MQqfxdhknJOEXsQ3Na5
	ZFyhsoucke+nYz6za+djNNN5r5ca0quRlht77HbFuMWKOk5FWtzSzahZ/a2N0NrgDbMhe4kAm/M
	BzDINB4gn+A+dXfDjMSWAqt3Tg1hJvHC3S+Rw+bgKL+L0ld6dqhl3iEqKJOaGAL0AKIqvnYG/VT
	R720Z2tgfi6kdn+4pO8Dn2Iq1bEZfamM1Rw4AionyblsXP78pP7IheyPIZMyrjwQuNWmI43AKY1
	4E9prw4lmeL8ymjjj0dhOiHv7ZfryOLCrRfXR5yodX7ULZhIzDqudECUcA8FRktrfn4TFoYq01J
	OSMacK5Ffn1kFNalRi0D6H67Qr0Us78Dd/tEx1tM8VN6bTSXZNPNy735pnGclMU1k5AK3py1aAJ
	ACFYD2B3lWm77L69guWJJ3evXme6NxCK5/Kpwkb9er1qWGO/KeOzYmclqhlHx88mmpFY5oMQUOt
	BeubGWsQT+Z4xZWTwzBa2SEU9ula5H887eCw6tk0c+VEo+BesVw99kT0BtoxMcSGIKFy0jLjDQl
	6BGcSCZL3eTVA3zHuXMAH7T0Hfjaa87Cxkr1bEYkBKv54BXyM0WmLP2JPtKpG5yEQaDOv9DvyUK
	bYDeCSLD83O9FjICBRicVtHU=
X-Received: by 2002:a17:907:d91:b0:c55:4a9e:a88f with SMTP id a640c23a62f3a-c554a9eae1amr332054366b.2.1796657107169;
        Mon, 07 Dec 2026 07:25:07 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526c34fe9asm380887966b.57.2026.12.07.07.25.06
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:25:06 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so5003942a12.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 07:25:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHDjLTCEcUPusUiQ6cSsV2GILQ5NadUXXDwVMYjswhwAcd3ffHLA+X46LqdlWTMljDVpC0V8P7HEg==@kvack.org
X-Received: by 2002:a05:6402:24a2:b0:6b7:f00e:5e56 with SMTP id
 4fb4d7f45d1cf-6bcc04e33f1mr6581243a12.1.1796657105598; Mon, 07 Dec 2026
 07:25:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207151400.91251-1-jiangshanlai@gmail.com> <20261207151400.91251-2-jiangshanlai@gmail.com>
In-Reply-To: <20261207151400.91251-2-jiangshanlai@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 07:24:49 -0800
X-Gmail-Original-Message-ID: <CAHk-=wit5VjmspAG3LF5GVnUd1uPnsir=OYUB=Rz68iY_ysO_A@mail.gmail.com>
X-Gm-Features: Aa3M54oeSCunL4OG8PM2v6fNuUZyis3CjZYJyrmWxXWxbksGtEnNxHEKnGBwbtg
Message-ID: <CAHk-=wit5VjmspAG3LF5GVnUd1uPnsir=OYUB=Rz68iY_ysO_A@mail.gmail.com>
Subject: Re: [PATCH 1/2] userfaultfd: remove the unused waken flag
To: Lai Jiangshan <jiangshanlai@gmail.com>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshan.ljs@antgroup.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: pyu9jdzbctak1hwsi6qdcqkmegehcngh
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E6FE0180008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796657113-211527
X-HE-Meta: U2FsdGVkX189c88TZiA8tl97XUInQOH1gf7iyankpueDSflPT8gJrrkLkkSIm0qEa+Kt8GILN3+Xd8rxODoxnbhDlC2zjpudOvP6cOH/iMqMflul5NkqvTScOjW9cGUNA23XOmEnIKj1FBL2wa6dMmZyze1NlTUTUfGSSWWSUpEPBlgd/3pRpNT3n3/NArM9Q9tGVhcJhz0UP7pq5LkS/9R2OMjBf1DQfFAaFWUdquJ/8mjcEEswunq/PNmJSV+6WJMAvHOrtzrBGeUZ992O370GK4tOMQtraSdYfovmMvQAnRPy+hsE+UQ3N4KirclEF7568m9eRaLcjFX8VxPMyC0+xD/pc417iV5G3eirOKa6Xsvt+IPzCgQaiQvC9KLNroWKUHbHTkO7TzwexaHpYIEV4HgVW/4o25ojYfarXwYhL+BS4hiRFFsx8qnGUuNBzPRwG2RDHKfm86nVa0HpepTXpRtN6auGwAN8FLBiNYQIyfYhL9sdrBq5IhMu2R4XkRK0yN9v4Bdu0wX588RsUA1dnjeQoF6aGtqY71YlG5V4ubvWdDJXefOI3/jY/FHu6O6ZbBvf5AbC3OSYyQXwzFtClxmx+rPPpDbVxHd4CKMlNw+k9McZUn3zeYyxaMFJroqarGQjB7FbFT8SzuB/hm57Urafk3z4tl+O4g7y3AwbBQrKuG2i0GPhTKhpAHZZFufyLxTqMXi6vuj4DXh3hvTiPAHmALG4nSObhmzpz4RvlCaLLIi45C1OfJqudkJaYZO81w0xBCAQBoHL+dAjm65r93Kpjx4qreqqrZFtIdQGtMlYKhv8J4H8gpJ6TPFaKaahZtmuPSaHkK6Wq6aFT6c72SXWQ1OBPEITIfQoK+QfrsfXSFJCZBgGotZ0hElyoZZjzgj7hpmim5QmcRP3Y0b0py3hhliXqnWNxxAhkgnHGJ+glCUfN/ZTrSZQgXw+J2qN+h7dViD1+crb7hL
 fjJf/Oye
 9ZiWU+mfKBnHO0bLRHeq4XwSPM3854NNtFlGIeLybbC7tOfGAuF7Tr1/OHelYv3Z0Iylp9VCu/7Y6M38AwpIZj+rR84KPxhiM8kKOSTLijFGa0xBPt/TjcikotrJfaCysQdwPJq6RK9SN/L1IgBtLJqCllqApkX8NJVgu1e+bDgD7DTa1VFWYOVEbILSTCdcAV2R2m3paAbD8QAr9fE5k4hF6DYiEIyfKRkt3YAjgmoQcEvB0GJ90YjI3jd8uHcHpioUAK5sdTlBKAGoldkMwK5XCeGMxaPxXdXmJtogj7lShy9WqwtFbPLrorNDiMxJ3xDeD2cG4wljNeeazo2eExFH2AP6dqSoBDn9CY1DoTSpNecGfCekJCyE5Cn8qDIcJ1Uc7pkF2u5XkRYTeTz+LfmXBdVE56INp5fsrI7oX466LvyzLH0HPoYFQHVAVKhIrVyXUw9so8wqltITqq67Ut3WVLRKiYY/n9atRKQlDOFTC8pRG9TMFT5WpvdD0Ec6YtG9aj+Xw0MmGVrcpoYL5diOo4iZ6UMwqo9bNHoGo/YLVKTKqD1diT2EC8LcildYRn7eO1MVe/KfRvtI4feRSRWXuWKmOSIua3r5cGbzmT+WHrb1B9q/lDUMgKC7hgxiZmn8I9N6eeTX90uQpIYBbLXX83PfH9dyND4QaxE1Q5LQz9rujN37VMr3hZQVqet6Fd2KxCxUnw9+i+8OmdwF+ikY7yfK7JaJHWYbHk3kmqipR9os9YPTNh2u8cOWDnx6K9EhGSKXhRnL2EbHoXwgs22JOVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 07:14, Lai Jiangshan <jiangshanlai@gmail.com> wrote:
>
> From: Lai Jiangshan <jiangshan.ljs@antgroup.com>
>
> Commit f9bf352224d7 ("userfaultfd: simplify fault handling") removed
> the loop that checked waken to decide whether to sleep again.
> handle_userfault() now schedules at most once and returns VM_FAULT_RETRY
> so the caller can recheck the fault.
>
> That left only the initialization and the store in the wake function.
> Remove the flag, both stores and the comment about ordering the store
> before the wakeup.

Ack. Obviously true.

Applied directly, since I did that original commit that didn't remove
the now dead boolean.

             Linus

