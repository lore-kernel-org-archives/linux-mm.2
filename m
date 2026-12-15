Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 092F1606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJqajMxU
Received: by kanga.kvack.org (Postfix)
	id D04F66B05BC; Mon, 14 Dec 2026 20:19:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB51A6B05BD; Mon, 14 Dec 2026 20:19:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA5016B05BE; Mon, 14 Dec 2026 20:19:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 994F86B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:19:28 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 20A0A4048E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:19:27 +0000 (UTC)
X-FDA: 85544459574.09.9178A19
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	by imf11.hostedemail.com (Postfix) with ESMTP id 54E7B4000D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:19:25 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KJqajMxU;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf11.hostedemail.com: domain of shoshitotitigonmami@gmail.com designates 209.85.128.175 as permitted sender) smtp.mailfrom=shoshitotitigonmami@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297565;
	b=jPd4Q+KH17K4USlR7ecApqR5AeRC8qLQMoidQCuHlmjhJfMZMQn5uZQEJEZo60NedXqulU
	kIVIN3hqsWyBR/P/AUQ24XPued4hfqIAzwLUsGH90GpPSRZbZBgeYnIG1KRDKZU+iE4mGS
	7CvFpjZchW/bVjBi3OVocG9IRgUhpm0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297565;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=6ntudIAoPDV2IhNCuUf7GYE2BCVFVSXn5jp4AeD1kiM=;
	b=yw3cpsxMOV/3egyAtP6+i9vZS6WktKgXgpXM3ehwuNywW7Xzyikwm1ibw51OpYV5Ps8+Oi
	IdV7gZqPW24SUkPajG1tJgYcgpV58/S4fSaSkV+UXeUJaBIQ5sD2FOx03UgMwLAvg6cYXc
	BSmEPp+FWjI/pZv/Nn2gR7TCkaWmyzg=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KJqajMxU;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf11.hostedemail.com: domain of shoshitotitigonmami@gmail.com designates 209.85.128.175 as permitted sender) smtp.mailfrom=shoshitotitigonmami@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b76a7ecf59so2422917b3.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:19:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297564; cv=none;
        d=google.com; s=arc-20260327;
        b=L29MZsaZZT2NIrCho+5raMta7aO0rm1XRiWYqXIHBF7Qb9M760FuW8bdoQoUtaf3IR
         q67lqyPcALIXvXavFV8dD6jwf6iBLYsN/e8VT16EZ5YeXZs9egIyktgF1/N/tquuREq9
         Om1PxEiv1/wzlfGt5gqRRfswDiIcvUOZXQQbk7abCfxTncMQPamcaJ8+V0vjpjuMbIOT
         REg2ttd0eNjfLlYPILk2eqlfc2ze0icRRpZygxO5g1R2c4xeKMNdoUhTqK6A4frJuEMQ
         HkK3yOwyijBQ4MGsC8ZCkmuxt83ranwqr3DPsAnZUK7I9GJFg1z2CjmH4d2GNrUaT0Vs
         xk7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6ntudIAoPDV2IhNCuUf7GYE2BCVFVSXn5jp4AeD1kiM=;
        fh=bPDNdORVRCirlt5LahBW1FG3Paw+cc99HOIL0yxuKMI=;
        b=jMwD91jNkiXPcfkw/d/PDX/GfZKtitd5DAsLvAgRJERSbmrmZNcpDGAjuNKAeeippU
         IC36XWTozLwmQr84arZ+NY94Qz7J6nePundwvS62i9ZbxETgqJ2UrMSccflvCr9SYlfp
         0BALyW1nE2+1dq1hdmlrS6/9eNihsCnDxmVAuhE06mEwhzSyLy6+gEfJVABW3gOsFWK9
         +5M21qgnENA48i5Qymn8y7K7Bgtkwi2IenFg7/QxR1QgoQUM3Ebqky/kADOpsTAUwEeY
         18GGNQqAweDjUWdAfkZzgCl/r5ZOG5VYaykgjskgzS5ELfnn44J8LC92gb/nVtrFICdU
         qcpg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297564; x=1797902364; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ntudIAoPDV2IhNCuUf7GYE2BCVFVSXn5jp4AeD1kiM=;
        b=KJqajMxUKPqcmyk+cW0qCwO8DXfwtrFbt3e3fCSoPP0ojDZULKVs82tPehEQAPc1G6
         BRnaaqIMRmTTVHZUkpN9CtsEQmyLYja9paTIJ/nB5wAe+kSh92zZwMmG2APpmWrETjqJ
         EhITrs7qfIxc3kHpKqeWn82U2YufenPzbkMbrAVl1vDZ1RVGpKoY9NaOOAYkXFfY3DIk
         TW3Z12DidzV4wq6kTeu+2oclJvBzGi6HoOKCim1WYfbzFiPtvGHIrO9PevVhjp6P1Cq3
         pSt36Af6jHM9QbdAsnFzbs2n9ATop8DqfwMX6+GoyVPDYGQVKNjBexsi7JVtubvpD3y8
         Pqhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297564; x=1797902364;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6ntudIAoPDV2IhNCuUf7GYE2BCVFVSXn5jp4AeD1kiM=;
        b=CWIJcSful5S/G/YYAe75+dygtMdP1mKren/NVMrq6xF2P7xG/+dpXXNzNX200EfdfN
         6vCXDgjxrUTGTcnZqext9dXIyIPzAZ95LdTS34k9zBzf8zNyWz0F8kxkSW8dl3hJckG1
         QP0WNoLBzsjzVptM4YVNdkbEhXO3NqI2BMHpwkTQ9IvdGf2yLwVODZxjdVvhm845dgQf
         E61iRbTbS6+snnmQrMkqpGTXbMxXmoxrhH/vFo5tsyqJjokCAUcUrI1XmxKT61FVZ8Nq
         oR37j174xYNS6LWryF7NiCj9nRNQQjhvRpwdrJC4K5uAkv4yDqOAJozWFtZH4KiBOvvC
         t/6w==
X-Forwarded-Encrypted: i=1; AL+hErGM7SExtT9O/jTZpKS1kjklxRTajqWnl14KqpbhbqXtXg5uWdQlVW2hkBdEg/GxXsf+To4s4aTvDg==@kvack.org
X-Gm-Message-State: AB4q+uGEqRTAlqpfTcgIVtCeE3waBjPffDMZm4PEhJaAeShyqdTRADSE
	HK/vwoBH9UFyuTc/oekK3Pw43+9QpyMvRP1D5tVJL9H4PykEo5BEqwdBE5yJPeeCnWtijZ5BnqT
	3X75V2XUKJWi50VnkGV9cg2vJiPIXUTs=
X-Gm-Gg: AZFdTZdAJP1Q0/CLZ0oFnS/P6PbpxYjJyiE0GSAh5S/0FYOJd51bJDq/1qkanXdpssi
	1YAjqq6tk6DWgwQPKk2QOXtvigwbWMlxdR9R+7begdKK73HcUoNr3KZfsAyxUC5U74egt0ZbAh4
	GVJ/+S+2CnLb3mbEj2EIqozAfM+gVSpRWq6Od9++wsrV9GrYky3dBqQQrRYIVbAiYNkMKnNcMCf
	cQfc8apWHqKpVwVbmWF5FNDSvxjGiJwc8CG5RWCbYED8e8Amkxnu0O0JxhF8gAjYFh9Ui5cgmFI
	afX6CONaX83hC2eJ9JyPspNpQhW3Eh3yG69aqn7rRejRU4qQBtsgTfjoK/L+fo0luXxhoUq7IzD
	7btGHS4SMiw35b02kJK7GTq+aUYCJAcdj16zrgy4NasNqoDHHROqn0iFIOa12oYAMld9fLOQ=
X-Received: by 2002:a05:690e:bcb:b0:67c:1b55:8b28 with SMTP id
 956f58d0204a3-68067ddf0demr2950698d50.56.1797297564201; Mon, 14 Dec 2026
 17:19:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: shoshitotitigon mami <shoshitotitigonmami@gmail.com>
Date: Mon, 14 Dec 2026 22:19:13 -0300
X-Gm-Features: Aa3M54q8xTfDdQoi5mn_2rJ3sK-ii4Jez9wWnjKx__YXqR5Eb2si6tMiuVdqFjI
Message-ID: <CAHqYfxL0zHFc=yEU5fyqW=jh-j6nFzni0Cv-8bQZwj2=3WPRYQ@mail.gmail.com>
Subject: Question about reviewing a ZRAM selftests improvement
To: minchan@kernel.org
Cc: senozhatsky@chromium.org, linux-mm@kvack.org, linux-block@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000deb7520662a1f2bf"
X-Rspam-User:
X-Rspamd-Queue-Id: 54E7B4000D
X-Rspamd-Server: rspam03
X-Stat-Signature: sbt1at954tmoqtbmgj8aynkhyze1yu1k
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797297565-652589
X-HE-Meta: U2FsdGVkX1/bbdLUjaz40GJTf8Kh+3hPrT3eX7bwUBEwCCqQcfsa7ZNRC8CjFQf5RMoGFsMQalCr5tyI43TJWERZ5IT4vJLZ71tnS5p2rONai+M3wZt+NVXO5DrIE6rYygGjLAcVh1Oms7hC2DVVYdoupM1hhPex/8W2L6L5Jr5Tr/ej1jM0D+Tjs+0MFPPrW1PjoGsw5W0QQ3l4HRPXs4kXG594jmukbbLJBlVNL6ueIWq0oMDAfBiOjXIUMpcMVKTM0FnVFPBvKyQe8FDMKILXsjYTMLWFr59IutMor3+zn8fY27H8aO+FcHihW6TAgvOelNewtH/7zQ5TPdrKbKVoTs7w2oMP0Vcx0dcmQGGWLh7vqRwm2nydFJ2URtvV49jKDFLJiUwl0eg32AuJM0ojgSL9BrUFqwUA2PwWI26NH1rqVhTrmDpT301p4V/06PSPNTVwOf0gj/bGQjnPEvmDyt03wV8zKK1jMZSVjuqSp1Czmj7gjPz66tF6eMqg9asENuErbiFBaYUvvra7peHBjOHbKrGtuszs75miyW2LpujN2PIT2uZ/lBaJoAt9MaCusWQHSsNcj25xqkUlRn6UhH+w8WL8Cn5pAOvU0eHGGxXJ7/cdBrbDRW+ZXlpuvgkOQJhybyJo6+TlL6vQhgVZtSPHnu43L/HIFfcZlEQ6uJjuLANDtbkGIs1STdWXB17dmKZHXFHusC4zqRPDBG/RcayQHHgNTW5i+A8MT1GP4dWzk8so3i1mI+UhbATHiOSHS5Z4NtUzgs8Usjp3WHJ8ZxMon4cwcTxyYcLzkcNu0H/LgPu/xYX1+wxWn5rxfOgEKM5fzbyg8yVx4Q3lkdocp98JLGqZdXNThtzJhq+seUe5+XrXQlmwAVpl85HP72l7ZjzAO3D1CyLmTCE7SQ5UxqIE0v3RQXNrrUp0QLqg3WaI3oFhehN7KCUAF+XL0PiS+9AwKhAfg7yChVZ
 zIFnQ0q4
 HpdEjVJlB/aoU0EJ3/v+r4UIi6fNkr6L/lT44vLJ0jKqgBVjlOnM15U6KEXtrdPs7H8AuqGFa0WVzMomUSXL8xZWtNetP3ILEafWlFaJQs1WxVP+rX53GviBWuoREvaGIgZVbVhGtT7XT9JbDrnFTnc7cbFVSVnEHlgrtcYtwGrt6Z5nzJkdrvcjuacVDutvjS2lCJTX8pYRF0ciG78W/M0tlMJBaI673tucFJgSwmUPeHw2jadiYDzNNwJErWlhbzszLTpzoRxBrQY5Rf0xDg2K0b7t+99qQpO/q//bLoGSkJ2x9eyBa4MT5hXSosGOEzGc3wCuKJaA2cTTfO4RpID8zWQKW3aPC2caT+fqnOl7PM6v6UtlpeE87uJoZULpQI0idYFCBA6WXb9x+4QbhDK5utKZxqipeiO5/PP8Ftv5xUogflIKZPnGTyj27yMSw1hCxys0oiLIUdXVIymkfpCxBZyV76DuXGQ/ss6uhEyL9a6c/F/IwJNqEbCYj2bN09xNpeJXRYJQ44xd/2eymu3a8lEOvTUHvmW39wwrSHEoP9AKrA+91pAFLMy0ZBK/U7JbYxSqBuxDUCvPiG4BdRgRNqLLEAEGxvOKxPgbCzJfvKT/AxHZs9j85XXJAHRejZUFg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000deb7520662a1f2bf
Content-Type: text/plain; charset="UTF-8"

Question about reviewing a ZRAM selftests improvement

--000000000000deb7520662a1f2bf
Content-Type: text/html; charset="UTF-8"

<div dir="ltr"><div dir="ltr"><code>Question about reviewing a ZRAM selftests improvement</code></div>
</div>

--000000000000deb7520662a1f2bf--

