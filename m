Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E53DF606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdPDjSKp
Received: by kanga.kvack.org (Postfix)
	id D32FD6B05B2; Tue, 22 Dec 2026 01:17:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBDA16B05B3; Tue, 22 Dec 2026 01:17:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B84926B05B4; Tue, 22 Dec 2026 01:17:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 845F16B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:17:28 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2F0C4417AF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:17:26 +0000 (UTC)
X-FDA: 85570612092.12.1804BDF
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	by imf27.hostedemail.com (Postfix) with ESMTP id 39D6E40006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:17:24 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kdPDjSKp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.134 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797920244;
	b=4pzmGbrcUgYRgzVR+emiBnK960+6ODim+9EL7kK9HWRFjGstCsa6L/IEKuC1h9EmtsKEtZ
	Y6t9+85TEuocMf3QJo9xVZonZyV8flO+X4MDQocS4UrBdC0o7fEbvY/okTcmzukFh4zFO0
	ztFDwoMgrmsR+cJzCcmtXdwJVCeQzDo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797920244;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
	b=vyg8B/guzFrELNt30llu65BOK93w79M0zoZgqzAk2zL50mw6QyaHs3r06Td8zvnmMQli/N
	jVR9PCCTOc55vA1rn1LXr3/MGPAiZz7DSMiIHIrweszOa0Vhdc1n2D0XhyGwvSe+s9YCDB
	tGQ81ksIbCcI11c8UlaMLAO4nbpChnM=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kdPDjSKp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.134 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-8666b65d9a3so210367a34.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797920243; cv=none;
        d=google.com; s=arc-20260327;
        b=gDsHuYijr3wqtASE09GqZqBVkAz6ebasT2HCNqRAXC5MOTvQlqE/UnSuArZY9kgzxD
         2xIkZkTQI/7k/YRWuZZ6epUvGzN05YcHA9BbkaObqcSbO+oaLhbt2mFKHR/hRObX0GHU
         0iOgsW5rIBdRM5KKqEKRe/XMNsx9Gi6MFh1p0lh0xvQIFEm2a+caZyTv65quZBPwoS5e
         Zbgs6C55eH3O4+AIjhQRfxwOE3cKpzp/yBhlOV0h5hpW/mE3eYNDwLOOIjmbzi0fgLmG
         pkQ6VnkEDNXBoQdNJKUwIqZtY20m/3Rn/YqPtY7VdQZ4cU/ooh1ZjZCZXzizaUF75aL3
         9OrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        fh=R1p0vaaO0vE1N+3SlWV4CNeofMph1ikfq8MKFvd2+cs=;
        b=TSZw99hR3yKzVGF6Mb0kgREpqdQxaGOpraF8VwW8TSfzLupuawd2lib6KZlHsrpHjX
         1zNoCSjHmmQxj12rXltYvY+M9TYsrhtX28JbnfG575ajmhBkZCQ9nXNKHLGmK5a6ifL8
         Dond5HH4wnCCzrj3jIxJXeUOd8+ZNGm2nqEgYtN4xOngnN+cduicV2+TZ5+niW59RE+j
         G+jog3xlipepacBTQV/DronzJ8UAocH7feMIA/S20tFeLJajzI10MZmLgskHnJNbLYqQ
         Turw8vMiPjty8kt3iy0qYJ22by+zl2tOY8IM+ojrZYmm/7Zx0CX/2NzfcKH+SoaNdlXc
         6h1A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920243; x=1798525043; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        b=kdPDjSKpBw49r1T58O7FFsZ+Nx8SlLhh3DkRpqo6MYDTEczKug0GAaXl70ASjtMtuQ
         6mv9U2UFLziqAA0anFjGrx9jhu/Or8Bf+pvZQ1fMCsraL4tZh+aG+Q+qBYe9/3QXHY0G
         UfOM2vX5VWIJlDfPs0Ekb/ifb1FRT/DSxuKZM0m7CIkEFDsSYGZzQayoP+umhiSKo/+i
         6wp5GiPuSKh/SQH+g72d9TL08dhftiYqSdwHzooP4rvx6TtIsrK0eeg5U13wkwVDGkDG
         WvwCfcB8ZD3c0XcRjL3dadpPnyyNLrnZTY29xuBpH5dxllHwKlyu8dNGYQjg+nIqbbVo
         mQyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920243; x=1798525043;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        b=JAUsArEd8Zo6cemXx9Kw05T7/tiz6zSSKjW575h5SMFYx6YYi0DWm3RwTFIjEEYd0O
         Nl8mejGADdsJ9cNO7uzModgVAx5qZ5Fv9NOe9N4BVCv+qFrNu4g2NNjsu+vcwRKlIP79
         sCETxYiJMzeH1wXq0o9WsLx2KG+CwWgLKMNqmerprqc3oiH+rreZFyxQ2/yEgfHTR2qD
         Av0rGByYX9gPfkGeHVnG2kFElgKAsCyR/Dudp2mFJqZuAHgB8r8kgjc/k7ybkCR28S3h
         VuEOrmK4lML+Aocvs6/1wSmM6vbBS9MF7DQX7yqSeS8PykmMMKXFQs1Yv2D8YM1kS+IN
         G+oA==
X-Forwarded-Encrypted: i=1; AL+hErFoezy7kd0CymuCVEv36lRhConNL+dfhH7RdZ07wQhnoTAIvaJdNQFiWRhrEj8+j6VSkWIIi4jS4w==@kvack.org
X-Gm-Message-State: AB4q+uFZLgeLbEsOHAzBCgJ2oa5tMFXu1ZuIabnEMh2JT3djyFWJKaIE
	bzf0jhJF2nRY7acne7SnoQvciDYqFYlsayvPKlxkAHlb8to3SL8ZTkj4/E3PKPRkJvuT+oujpug
	sRq7P1t0hiFFnIOVY0HRTvY/DM3gF8i4=
X-Gm-Gg: AZFdTZdAbbx1myUVTxJhPn6s40kJsVx0s0O386gVJv4TW90bv7n/xdHI1c2rZpzLgO0
	OWKOYHgKf8s9BDworqB4B0nqDauNYRQKElkWsyF38C1kaObH1FuldTow9NFWtOUAxBI9r5UpGOj
	9bcS5gZonZjAw7gd9S/Vqts2f4H4pzQzIfZhlG4f/H9S3aIcsYJsh3M8hATfeBqsv3KXvY4oaV4
	swaN+aK/Mr1Y4PE5hWmT5/z3psUXVxDbYYGeNgxIWohnzoO57HjAQznd6YTzRAqVKxoWbBZAkAw
	f3wuW5pQaTPfQ8tCUSfk6lvTID0aUUflPLD6p7fkf0aM8X5bMVCxllqMgfCKX3YUuxIX7qsNuFY
	XEeHfVDYXIxwVm91MHl8JY+LdkK4qdPrEJepJmFW5aI8xTPKwWQRkhqNM4zAGwrV8sK9V4T/r5S
	LIaOFzQIiUlC9FBc33B2MFABU4ud7HWx7A4T4W7Qqfpu8Uww+i
X-Received: by 2002:a05:6808:1b0a:b0:57e:e1fd:f9e0 with SMTP id
 5614622812f47-5899e4ba965mr970131b6e.41.1797920242984; Mon, 21 Dec 2026
 22:17:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com> <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
In-Reply-To: <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 22 Dec 2026 17:17:12 +1100
X-Gm-Features: Aa3M54okEFy8rCwko3f_TTBfpyQT5FjIiuqc2uuLuFSpMM8w3cX_FPrNDXZaT3k
Message-ID: <CANOyQmF1SE5-JCf+D83=dp+8xhsaG6VVSQ_=o6_Q6jpX3xJUUA@mail.gmail.com>
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, damon@lists.linux.dev, 
	Johannes Weiner <hannes@cmpxchg.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Kairui Song <kasong@tencent.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Ridong Chen <ridong.chen@linux.dev>, Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
	Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wfk1b5t76emznuf3y8pxbr11jzudfa4a
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 39D6E40006
X-HE-Tag: 1797920244-970466
X-HE-Meta: U2FsdGVkX1/rCzGO3LWd0JGyVaFapKTLDnALFU9HDQLlKijpvDsIsXUNRdcbCsIWWEXQdY7HvltGbzKZLTnxzzYo+YsSeWRr60agGICkYcUEeR1BgrxE3CcJVVdcra3KxQOjY62QdcSP03X11XmW3RmARJHq04aBKh1mtFSY340cssU/hM1OYuDsjf3WbmBjL5DIkcbh4UkQ7yecXYVwbQDjdFEGU0b/6d8jpnQ6sXZbXTBMI5eKAQTaycOePVY6s4z1NBKBHEzJnKf8Ru6WFmVrZL45SdRblHhg58DA9wtrG08BDHTvA3FydDBDWY+Wtl1OAIDWqRnlSwlPPHU73Hqu06uc1GIKgYlQQLZovswTdAfznZxFVLd+m9hRn/4bYM4da608gtz4qLMOd0FO1ZUWTfMOHJyL4QKIicCEutao4QaNv81cTM6RBabtjfVT6ifL9lYnh0otNvdtRMmb7uT92nDBxqDYfRHUuSnUCIsKubgMCSPCNEXg4JEgKIWyz9QIw0KKTrMiWj0VYrmmGiNn4IZH7E+cXXMyRoS82UL8NG3Fyvk6uOSgNzduyd+dD/8IOEpMGzlx1kZZTRHYvX41gMqxMag95t5IJ3kl2oCsMcs16SQ31f6DVsZqEA79LUH6VygB8rItodnEzTiN1crL7I/LY3gAqnWdXW2aM5gn+fj8mAjNpVXQkGsrsgz9t4EicMXhslb0a4nxGv6pYSgbRahF/il18V1EdhMHmC3cJoT4u/puIMBx+ylLEthc5fiJMzCSCc5NVCuhyrH2ctmGzdlSoAlXSGXa5eP4S12Lms3HQ7/Oc8GHqhh/raz03KEi0viJ76RV0/T1WnL5X4zcBk7gd5c6GTcsMAkZYf2CufgNh4MYsUGvWcjesoY2wOtGbDjAFCaA5A+GJX4V04EnwWtsr68heNRZcvSEFbrcEj4IeUjyY1BI5FskLhWiGPbVICRQ7oBTUWcpxxY
 t++pJhqJ
 tbcXFCAjLB7aerc5IeLFMC2gQEauTlHNhkgQatJtxCy6UdpAG4utOmgWmM9Ey+EqyZ7jWyC+YxdKWOYfftQ46NFv+TXdcqgHguVmoEiVQH13vZ2gHGdmJKmSFmZ+jwnKKWcelcar/BVq4UuNDQmHQmLds6oF16ljgRhj+30y20Zvm8MEO8slmPDAJuQeLMsE6B4zNQU5FBsc+beCAON1bJP68geWoNQfr/Rxe49PmfzyB//or38AhuBmT89TJ2QJpy03uMSHNuFAe9RjS/Tog29Dqza13gETrFDwvV1tfr4ME0BpsKkMhnAw1G0uXQmvHVGSycDzGNISgw1zUUz/WaMNNZB7qzaJU/AL2AJmIWdg4z+gaTaTebmJlqofllfJ/+gJoKnGDKWIzshUWYoo1PvX9O/ZjODN35mJ26CEMKg0z68SQndN1JEMsdc97/NV4pNDW8bOpLb7bjQzrmjWQ9ard2hvavYC5l2RJu1fOGB0JNdBhGzrwyBl81H9MLhMYZQTqiu9AQC0s4Qix5xNw4yHv3NxyFWRfZrm5p0sk0KoXSGP6mSbrxxyUyCphPMh7iM7PPP2EmopfbLA/13CQrJdYIFNXx/mAsmDIBPHTU5lk+RtzPlsN898PEvlwFcipiOpp6hxXFtTAVnwYiWHKG3/ddf+X7AKftPixd6SN5ZtcSEOA0PiQJcfpY+58h7tbmCegwkX4vbTAlJ3LeMJ7M6zZE7zLE3jkj4S3NEAD+03Hoq4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 5:23=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:

> Is this urgent? If not, it shall be ignored [1].
 Feel free to do that. Happy holiday :)

