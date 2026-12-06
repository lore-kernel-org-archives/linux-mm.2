Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B024606A32F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 06:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLF4CZ7u
Received: by kanga.kvack.org (Postfix)
	id 249146B00EF; Sun,  6 Dec 2026 01:30:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FA6C6B05B1; Sun,  6 Dec 2026 01:30:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C1F16B05B2; Sun,  6 Dec 2026 01:30:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CD90F6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:30:20 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 55D781A072B
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:30:20 +0000 (UTC)
X-FDA: 85512583800.02.0CD6728
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	by imf29.hostedemail.com (Postfix) with ESMTP id 6AFEA120002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:30:18 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LLF4CZ7u;
	spf=pass (imf29.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796538618;
	b=aRP2ZLsds/MXhicRPFMwFMlHa+ZFj31ZejSJupOUECurfmEXJSn5x0lrMZz0HOEPorr6A/
	bH6O5nTiTtK1TpXvJ0MHiRbNT5qufCw7fNsjiqHKwKPI/Ox5lkNamZ1nfsKeWbzmSaxOwx
	ZVtm3NnaE4VvyJjvqRxtBuN1U8VKrdM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796538618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
	b=Zwm/gVqBs8b9aN5YoxSzuvdeBTQy0nmi0lGCI2PY6jVCMzA7wbihtvD16+TEqAeLIsAdV0
	hY8fYVTotQREX9nnjPuZgqLOoxKtPGYXJ8KFc26EYBffay9FcEiteE7CPJCoNdBcg2dyLZ
	fZTozIpSdXj3CtBNJtLWoh0QpnnPgkU=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LLF4CZ7u;
	spf=pass (imf29.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so649626a91.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 22:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796538617; x=1797143417; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
        b=LLF4CZ7uNkgJJbCsnmPRWv8x9KWFIuLZdLWNn8SLnYldF6yf4FTnIEAO8wgI+lGRGY
         I3FD5096QsEoeb0LDmRDoTzKBNQKeGb5T43w1m5xi9wS7M47e0TiFHG1xa8QANKM0HSI
         BuqmArcJtig0/k8EzixkD3FNsXlaOE7P1m7CJ2kthuxuaIra8WoTNtApqpqGF5l7MUXq
         0qrCbnpGBW0rYZTOP5LoLGgjyBxzqlVnkRmcGnOjEln6IgjrD7fvRFQZHbLSDpm3kjFA
         PmSb9734iiaTXd/s9hpp1m1ICvFzZ9UjkwKyYo3vBUXrp9hlW5/Jt1ItuEsM2Z96EjGH
         PWtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538617; x=1797143417;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sER9I2jKvvmAQznhw7rYBlLeXRgbTQVm3dSH5VQI5cM=;
        b=ls2pvgUkvnHNAAtASKmaObi2x3E/kiFjXwqZDBY/bcVlGVa65/QVYROVu6JyuGMCp2
         KU4RxLTgLtQCMnp8DQHnOgDwJegRhAV9V/Gr95Y9wBw6tdXM2JqoIrBEeB3oKPxrSNrq
         LnC3bZ5TVvmWoYEe7McsCT/Cy+q7ZKKmTu8aLvVK16GII922C799wbGHTrg6T/IOAIF2
         TKxTvcJuH0lJuTJbZYM6ef8FBypyB94oulsQmuZGyAqW8GMQGsKs5DHMZZTYhCRFEuiw
         2vb4KlVB/SeHALpuVaAkq8miGUVPHNc9Nzh4M/lGNIoAxp7DFY2T0t7Tcp+lQGbZ5Xwb
         +ITg==
X-Forwarded-Encrypted: i=1; AL+hErHV87+BE/wDA9sLD9JwYCOX+Juct0d9BukGuoojMz1CY9W1LBeV0Yim0prJok3ysELgoJS9s64l+A==@kvack.org
X-Gm-Message-State: AB4q+uFhO2/LPv5bMSKjEoMjeZrxYzjd1pwxCkTPkwY6f8+75cs2/WSV
	+djrhgE+Mm6qi58Yvcwgwv+ujmEl3ZtPs7EHJ4lI5FoGFUh2VQGIrpDt
X-Gm-Gg: AZFdTZfsbw0FZd6hzV5GKwCaPYWLdvdIba7RQ28PmmhjNMDdvLoxLldFVQdY/viQy5k
	pJmFrZvpG0AGYYKsmQsOzAmXaB3NHkGSiufjM2ziw3Y5g6FEFoJryOx0/MHZ2X0RtmPq8y0e3MU
	eaaH614ssN+sNhw+SX830BO60bmYHFvXEaLYZGkhcnTEm3rBXBBsrSp7PEfaebbRLNsQ05j6NFy
	uhtOJ/LrbqVr15I6XXeEbHVJyyu0xsiROaJYuYQVF2QqYDDsUmO9cp6Zq4xebEnxsNw6N7GbTTI
	O5HSR3mVoTsP0ZI/DCB523NJRR3P070PDXq3wfSdcepr23xA1wq076nTXMAC8t2cOtXmPtaJUym
	SlJV/RkThhq4LGFnUN8++sMYtCiFrMOrLB91kuNlVvZn6gbnkkqxKU3IhJAYfIonoPmzQ1ySyf/
	2n9n+5lgCuuwJFFYsM4vSKR1Jk+CbuiXBgGAUWDdWczmEAxyDELZHlbURhX+qIardnPCi82lDED
	T7MDCk+H6hk5dXeBrUT17QsIPGJMNol7U4Cx04VBUeSkmeUfdqTfsZhARFp6MS4owKMSFIhKk16
	Bq8KHjUwvV/3JCbuKwV5O8BxAVUzV03ejF/Ws4mYruCO9mcqRW+hDg7zGiSB493oK7qKbRf4VoL
	YZLkmJt73K8U04a5OM2BOYNMFZWfpHgAqrtBwgi+i7n0vAwGpZZDZsKLo4Joh8Q==
X-Received: by 2002:a17:90b:17cd:b0:3b3:c998:6d6d with SMTP id 98e67ed59e1d1-3b5e0628800mr6653961a91.47.1796538616942;
        Sat, 05 Dec 2026 22:30:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm16875360a91.4.2026.12.05.22.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:30:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] tools/mm: add a drgn script to show HugeTLB
 reservations
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 17:26:07 +1100
Message-Id: <179653836707.1483123.8470666280016473618.b4-reply@b4>
To: sashiko-reviews@lists.linux.dev
Cc: Ackerley Tng <ackerleytng@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Zhao Li <enderaoelyther@gmail.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-debuggers@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Omar Sandoval <osandov@osandov.com>, 
 Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>, 
 ye.liu@linux.dev, Jinmeng Zhou <zhoujinmeng@bytedance.com>
In-Reply-To: <sashiko-outbox-252190@kernel.org>
References: <20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com>
 <sashiko-outbox-252190@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6AFEA120002
X-Rspam-User:
X-Stat-Signature: r41jzyyk3ac8esmt9doy9jx7s8j1ayt7
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796538618-961308
X-HE-Meta: U2FsdGVkX1/lkIDkXrLbc9yJSc4Dkq1l54K/Pm1FfQA6Z17bUdd8/n1Eck/U2BzV+AQ9XAQbwIy1cDe4j4iDy+Cd8nvB2p0wxEO2rp1txXLF06MXujNMNT4d6FAt8JgvE43QJ0MNECnedpUMCQ09Sto7Ay32MWeW/Lyw6ZxP3wf6lVBjxICeYSo01M5bHZDw7c08WDzj6jZDr1HS9cpHnoN4RicB+b6s5NGhpsuQnaGp2ip/yJoyyrgO4DoZcIEsUMdlV3QMVy1VtxyLZvL42AE7//J/2y2Jk3r0iA6UhU3AvbRESnPCT0FVsPaupfcfKG8BJYJf1Q5eMNk2dja4uuQIrfl6pD0xZrgB+6277/El3AshyGtuWMCiiCqEpuUSZM57JZvxl7sXn0PK8cbdIaHzStQuzSDtejNVusDlrfWZWp+nqn3mJkKbTj+VuoReLMYXVW1JbqK80/MXvfU1XWDv0XdJMVQo6aSpFJWM6nXFNcxhTFHhXOqz9YakwWVxRH44W0ZESsv9hzdQfz3L9+Oo+zv/cg9Zkh/74pDMdooJ7cWoDglh09x3kXpnFhqnuIU2BRon+m8+VTMo620mHVt1YoHb1G0X1rMoW83IYuiuzWY1djr/+jZqOi+ONYOJivLHcmw0rxcLI+Uw0B8h9wbWNUq4zI3heG63vT4sF4u40xYH37r1OjHvd1LodEHrQ/J7MjN1PFbs8WjxBec0sDsPCOBzhSC6L/WXdSGQFLbG3VL+y99hUKxQ7BSjK8xZSxrtxsRjZSmyK4/vkwyrg4nm+MCNv16KrgkCM0xwtdOdBroxeNtNcNzk6cVoZkME9SV6qrSTUhEqyeuyUWRo0DZ7rOlYwV1DU5taLByji+ujUnZn4GwlrPC3Cje1a6VhS1ySIHcFkmL5Ma/ErM/DY28j+VUwXTgJr5FrsJFuLvqlAYAqNov6S0zpijvoSqkWqfyZRHQ9LUBJNfDcwLg
 XVFji0lw
 kuHWtEnkX7hu3ikS9PYsj0oH1FII0o/0RGYO3eHNyeayqm+PsGy0mkctCQnAyMFUFsbtsM5H5ar0NsKCr8dGJOIcwsmZpZDrW1UZEO5asCvUTc+75k0k9T/9lYR7jLKKPotvszOiRPc2WRJ01zULx9WZuaBEFoHH4zpdURT4z1hhAwntzeFxdRn5kuH4ozf9VjtorfJqvVtg8wxA7PX5V0btpMhLndpGyxT7XdXasoY7UC7gFTVSSvVFDNxXW1VO2W6/x8lE+qPaeJy7NXDoeHYLnD+zKkWIyV8/PuSF8dP9PRuS0SIf4cR1UNgMZpforgZnvwDX4MqAe4QFO93nWSGyhxpsOhmMC6jX4tjv7RdJickfv1jgT1m0xGTo/pzajexwRY1X+xlZHmRb7TgbITSSSHWfld9wLs0luzPHV0BOEI0d6C56ID13vvfkE64jy7N6NumDyFH1WxzCSbzm8JuoafbJ6bsI56HJuEeuDQunyVcJE30ELt1uMsqrUtpjFU9IhjR/rSb2QSt5nxOywNUGhyLPIUKsdUfBQGcytilHvuIlH4n7dgUxkWW+XORCorbVI74oxNsbqsXAirramreVyQsUvH/XGp7XHPGNBIbctkRKQgCSq/c1T/qFEPbt5a8px5cv28Yucg6A64vLQnggxjoumN6tBBlOd5Je3sisIBp4mH3kCTnNMqMUrS2MduoGKRkhqY5VaW+OXnhunf8lY0L8jtYe9Ild3fGQ2KvxkQDZfwsu+3vNDFx4bj19u7f4J
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sashiko,

On Sun, 06 Dec 2026 05:44:34 +0000 sashiko-bot@kernel.org wrote:

> Does this container_of() drop all inode names on kernels older than commit
> 2420067cecac ("struct dentry: make ->d_u anonymous")?

Yes, I'll use d_u.d_alias on older kernels in v3.

> Can private_mappings() walk inode->i_data.i_mmap on the already-collected
> hugetlbfs inodes instead of scanning every VMA of every task?

Makes sense. It's a bigger change, but I think it's worth doing, so
I'll take some time to rework it.

Thanks,
Aveline Noir

