Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71A53606A338
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0n75wIF
Received: by kanga.kvack.org (Postfix)
	id 729816B05B2; Wed,  9 Dec 2026 09:23:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D9966B05B3; Wed,  9 Dec 2026 09:23:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EFA26B05B6; Wed,  9 Dec 2026 09:23:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4597F6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:23:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E30E41603CD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:23:02 +0000 (UTC)
X-FDA: 85524661404.20.675D2E9
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf25.hostedemail.com (Postfix) with ESMTP id E8D7DA000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:23:00 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p0n75wIF;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf25.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796826181;
	b=wbIgdi4nZtCxv9untvdHapzp3sF1dFHyBBki3agvtcS1NNjHu9K+1WovdtGpZ6p5GPmx+I
	cyoAkqu2jbyH8sxgOxY+13O89CUHGR3nNR08W/AiBFVzlRCs188s8jyeUXV3UXU+325+U2
	P/9OYWlIKYVN2VacgLp2tSPg8rS1tz8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796826181;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
	b=3/rlSAvTUrmkPi4j0OmswDl/ZK97goGe4yQWRHTmO1jgl8u9g2g5NQSzG50R7bcXG/ovBW
	t4NE0fxzf76KWnijlGQFT4rv2mb1aHDrBeegMXK3HQZoNvVKLIGpHpa5k8NirDGQBTZsOV
	QVnUMpj+L/2JPzRGgcLRScV6m/i9hqU=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p0n75wIF;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf25.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490d59c3edaso628503f8f.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 06:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796826179; cv=none;
        d=google.com; s=arc-20260327;
        b=kNbNpX3/X0acG196StzilijrWzDnoUj6O0HXtOokRZmlKYWIfI0JjGgV27ipjd3ckn
         9W0ixL9xB7GJCYae8iPk4BnJJ3xamws9F8Paa3ME1BF7mwbtv18T7aGXIR0bqFD2akXz
         nU28yqsXhHZGx8vAjguunmRYDH0RMM5vbKPHxWhluXuArfyTaaSQwObUNLWnxcI1VvAq
         t/uJPpSKmDyIVtObaMtiLmdy9FxlHbU5efFaQiX8gqsAIq/iI207PibTKhkVquUIR53B
         ZPz0ACzInHLgwCBRW+Uzh3NI4IHABGG4/1LSpGm/U/PybDbM6hBbXwpwX4ykhJ10n+lb
         EldA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
        fh=7WLSR7/H3UzgPCJRXSac1jR8Qu334S/u2g/H4MwymO4=;
        b=JePBvam9e6Bc6bmCQZkcdEHiQwokTvnzcqmX1sKlOs9yNVkciHmoBr5yxJr2xr5sJU
         b8EJcwTwz59EzpAQTI2SwWXBoZgcfdSu4Zn6gKiLfL4fcE5w4T3XcMHGPaEInjS8vTAa
         pHhExnywuNieFVo+cvT+362br8MBdE85ovAJ/Gt2ybEigN/0sVt8xW802Mpxl30C8RkD
         Cdbo3DjxAcbelbAfad82b4DB8zhoO2WqblxssTHdswm7S792527VRpI+zinAHJjXs63i
         C8tDco8+6RhtmE8lk5hP5jJzWzwmwuin3c4aL02fgUaRDbdJ8cbxEDMdD9yd8ko9sg95
         IZMQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826179; x=1797430979; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
        b=p0n75wIFW6r06oes7MWJgM6yNpKQosFjnoVloVM++kI+NmLp3a8lToC+KwPZrEwjza
         2hLjeJwAuUelX32pgK9PLa/pkNzREBPwNWuCyBr8NdNZozTuhCBKnIRrODzpI7G9RIxG
         ufgs30yCRiDQ8ETIWdpqeAR+yt8HgpWQaxXtthE/Aqfg2AYpeLDaZFNQIo+9VpASBp54
         bYXGCeOO3XuwxgacZ+gKnchp4TjCywnexLXMLd/ii+1WPBMzfl9oi9dyxsVuSBXiir9X
         fG/JjqBr1J3cY3Hkar258dck7Hlh0LCVSvNQ/Jb0QDZz2qoryipROcXLeyYUNKPyS1sY
         EyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826179; x=1797430979;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mbn3uCs3F5Cauk4c25Elj3lr5uCMTUJHJ6dntm8PKQo=;
        b=iLfxt2mDuftHLnysLEb4xVXw2TbmdniV6fD0VRyj747mZvnGf0gliUJZy1s9tQph9h
         cFFDKXmVQJvQHT4q8Or7UC6uLt6KJeol2yZeZwQJufChQZ13F72epE4PvT5DFa6WneW2
         Nipz0EZxBbhdbvg88CbXyHd5N+2y7Ngb6suTk2FVGFgNxNSMCneio/4WeehCQXR5hb7G
         FpN9aeKKmQCb1YwBvZ5g5o1soXEC5B2wsSgQG9FkfWMB0VKQt/HChnwQM1lGWZWoYrjI
         p53keePBrqSSy/dLFW7xFyRxhJWlxjbRY0TGMDslJTlT2lhi5rvZEMyJMqBpz2u8n7bJ
         SAQA==
X-Forwarded-Encrypted: i=1; AL+hErHae5paPv2pLjhvR9pID7CZN9rjJUb8GTYBIlFStH7Mz0AmVtIVxN78sSoPAtMHi3J/e1WrX1qu/g==@kvack.org
X-Gm-Message-State: AB4q+uF1wCRnWEUCfAGbaEAURe8rbj41c2tgD9jwsRm4Maz+OX4mH+dw
	0IV2IC7Btd8C+SR3yd/R3OedngOqyO/+yhlIkHkhYxpq116OYEIsaIYLfpbw/dIL6Ykg36IwsJr
	WpqFxqVGGDT0xb3hKWVNfFzKS2qexb3w=
X-Gm-Gg: AZFdTZeoz+MUrX1WLvBdkxB6VNXhhXLHZiOPpfiIYGzG18IqqYHAcf9o+kXMXt78gPY
	5xIcqG80NbFLG0hRtBAz+KaFa7AopAdDfqYMvxVL3FQ64IqHcNeXvAFjHnodqJl5i/X5oc7EIkH
	q3RRtGS8wte0hhOwgGu4UOYFPzpHPVQ3+udgGg2Nsyqx7XR9DdoMBCxo6sN5kPKwQjET/+xLkDO
	kUEZVbO6iBMMTaPbvQEY+/JTjPK4QrnGU8Mb8EohslgUnEV8N0+uoRxPMQl0e0E6EdIpTnn82Zj
	NPuK6vSk9B60ufNztf3IY6zT9pEIuLDUvdFwCeeOhk2Fi0WoZvAG+GP3a7/ba7P9iwQqu+rkHRg
	oy6RjU0TbXKH2T0eAGPZ1aKhqNygoyud3jTS/BHuburYFmMnv0fsMi6wGqS0HtDU77yTxWhU5Wy
	zi3UThITIZogYnarNYTCEPF7N86T2uYqAUdp0pD9dc0C9rUI9xZHCyrg==
X-Received: by 2002:a05:6000:288f:b0:4a7:1fca:e537 with SMTP id
 ffacd0b85a97d-4e046cc5205mr5537930f8f.9.1796826179262; Wed, 09 Dec 2026
 06:22:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208222554.1468689-1-yosry@kernel.org> <20261208222554.1468689-2-yosry@kernel.org>
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 9 Dec 2026 21:22:47 +0700
X-Gm-Features: Aa3M54rCojWywuaMATnKtvovEihSOkpHoko5vhKHU1l4wWEofIZ8jBo94y0iSO0
Message-ID: <CAKEwX=N1dwxF9aF+DKHB1f33j_2HJ41L4oLve9fO=dOHMzCb0g@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E8D7DA000B
X-Rspam-User:
X-Stat-Signature: 1z4ydry6xm64q54jbt1j6oyyjge8hs89
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796826180-872686
X-HE-Meta: U2FsdGVkX1/OnVku5EUPOSlNiNXDaHo0hdoqOLZaCh1ZAxSCBorI1wLhtQVbL9oG4Rgu3YOJcZVduk0TRjIkRtZuGHZu/PTIJou9jirxH8a93Jlbaoab6gQmHusAPnzHw2yA0uRNc5a/JvJmFChTzUhaY9Db5zTznHhyKQW9pV7/p+ceUJFB7EpmzHPYUhQtukpO5/s82PxgQBSzpbdZDblc9C757tT4QEaAJ2zzEcq0OD/mzOHmHE5JhN/0jHzU7hZ4E/i150AXQlKHqje9tLhnG55JEj0Wzp/Re5wmvtICJEz3SLGzBcGf3cop6T3ZQQHITANevRexWeFzljyMoS1BQ7h8UKS9RNKKhG+UzJ4U5Gf5c3eaSzWbxXfJy7dcYKLgQ4Mcw5NjexiT34jnWyz4A8FCvyk2Hw3d9J05HFTanCQcqWJR0sq6TTjZT2TIfc2euMrWdMSv/xeZbCjJp1AEGRuRV+xeDTag2EV0jS/DXxsZOMj9oU3HAuhEaVUz6d7uRWyYPKhagWhFVyRoOJzJzu7JCNUZPGccRi/e0tvgf+9oAst304CxJSiSOySp8BcPkhUKSiitLzT/m3jqiKskRUkrnsX/Y6xfQKOq63kIE8Dgu8VcOj1YyKkLbAcNxoOirFyGsN2LlZ753qJduuJN1B4At9tAuJQg7xz3JQ1ajFGp8dgczqqEkZzhlk6Jql6Eha+Ud/c5cEI6EN5Wd8ALzcoHxIxrt663AAQzXQCokSmp2YYuLv/B+rQB9uow8NOyLewGfe+xm6ZuYln9etDHZFLVIQpARxiMVceDAMO5bEXiu10q39cLR5m18ntHzD9kaLpzYKWvvUxmAU8wQ2ki+LpYEJlWMxbVzw7LTOtGCt304kNbRxdTPQhv3nIUoJi+zqurxz3Yv70cKNZvYRuGZEPhnLFBO+OLTmSTh+T6cQFPWD88YQbsFV0ajSNCjs2x03hAj6//gq3GsxK
 bYMpbglg
 B3osKHFP+KbRlFWUbfeDUAtuqo7FyxMeXEhYZp1DGxGQhYn+0DZ08kJAbVw+JvXgg9EzNV2bg8SsTPNG499FjIbI9GD9j3IPqgHby2VWrqaSVkWdV3tTDl1F4VrHEy0jt3/HC7+nb77gjVNvWtRy4mfKp5cMjhlWj5EgiB1pD4ZdyU81M5J09eaxHw/bW/9oBtDACQTpYqdFV8U4r6cUEqH0tPnKKYkz0In8PJyNVYm5vxhWtRN9WN0TcNIa9keCRxgxfp9a0/W/dDVx0NpakI/7uFCg6xJqkKNiWNbPz9Xm5uA6qBCMRybNeNapyRy4JrpGw0JTH45UFiYaM7RrdVZwcxdAtRCmMg6tmhXTti3juuqJDJu6KR5LR80xuu/UkM/Q0HTJLJgSHv6AOxigzwwOYZ/Rr/YNt3DJvmq2slWxRICy/FkD/mDzVyDe25q+oIbH+NXp5YDFeuGMY4qfbHWZUY7AAyWhypF0idLi5jVIc5ILI0OMzsBB9L6OIgvRJqCpvAMTQ3iCo5kmOYtuAmaOkFo2SfopH0NAQYMzDEh0IvKBzkzQG7RZkD1l+atdtlMPUuUf128wAT08R83Kw/zbyP+l0gGAV3snDRjt+p7UgBR9h3QHICorupRNU9t3hAyVBU+v9bfRhBgeT0kbYeHXJRw7Tm/i069AVgS4qiP37WvtWYdVq/9xNw8EQQjT9nlJzWJ0mUsxokATBWsCFn4QhToIERucVHZEl8ABtA8Sp39s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 5:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.

nit: annoying read error paths? :)

>
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
>
> No functional change intended.
>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

[...]

>
> -       rcu_read_lock();
> -       if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
> -               rcu_read_unlock();

Yikes did I write this? :P

