Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1847B606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 18:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TjtT4ueG
Received: by kanga.kvack.org (Postfix)
	id 361086B05CB; Wed, 16 Dec 2026 13:38:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3395A6B05CD; Wed, 16 Dec 2026 13:38:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 258746B05CE; Wed, 16 Dec 2026 13:38:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AD40A6B05CB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:38:25 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4E193160ADC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:38:25 +0000 (UTC)
X-FDA: 85550706570.17.0F11A43
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf31.hostedemail.com (Postfix) with ESMTP id 57F012000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:38:23 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=TjtT4ueG;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797446303;
	b=Q1IhZAqDQnvq4h5BnooTVDFwV6w8DwNvgYEZ+69Vs8dFF4O4dgnawMr0iYFlxhikhA3YgA
	GxppFUiKsnT4wY+yns4zH1Gg93HGw1ppL1SaRYw+Gp1bit6UYD2UoJfUM8ZzyhEQY9Z9Jc
	1H9S/4z1RLhG5BAoszdWpPIRrLHXOcY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797446303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kBqwB7AP+tC88L/JHfBLQGqjRTIV22bJdehlrxx2s0o=;
	b=PRsgxRUkrD0UUgzXaOiJFBu8j6B1OwgKOLjGDHJOTbB4kDYsSMwoJuDYj1C5BaLIC/nRxB
	GmKAr1B90VPVtYW/TQOGGZVhaevhqD2rVYXcDEx/FyeWoEdPCTn9kZAmP0LOX/eYAinQmz
	2HubOxC5XpahPgkoxvTTjl3qP3B9mNc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=TjtT4ueG;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560211b9935so23331301cf.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446302; x=1798051102; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kBqwB7AP+tC88L/JHfBLQGqjRTIV22bJdehlrxx2s0o=;
        b=TjtT4ueGgQd/tc/e12pzTIBxNk4vfNTshgsUY+oH/cv3DuUkdKbwN8Wk+ODGOS+Ud9
         JYAW8UexIZ+BXtnPllL25Tn0YKvTGAo21xhvxKlRW/bdcpD5+mWup9ot1sRXEbnFQIIB
         bzKzLupf+STuH1lM1YtsLoY3BqOPquReNCCfsabyGPrVKdaBIaanDdpFTqfJSKWhqLkg
         vcYZfQ1KhHHu5Sv5/L3PgGQ1k0B9fLRPdOO3I/DZDUm44KkVxhALBbKlSgOQeLfkaNJ2
         mxHzUuaG7lRAcTKKcZ0NIAgts/8XLEd8Zr5E9GEUHDl+/6SH0NFBOAD5hEGO7ozhvLNF
         RZpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446302; x=1798051102;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBqwB7AP+tC88L/JHfBLQGqjRTIV22bJdehlrxx2s0o=;
        b=VN1sLGPNn+4wIUAekLpBPoh1eVheWD6KWuShB6WKbgI3YVCd3IcVrKtzCLjHGYrGTY
         +yfE468JjlXTTGeHjulcR+fPcgSz2pZ92WqixignEAKBJexGqKS75hEbkyrMWZtnbhvp
         6Fw4NrGZS1nC+FW6UbqBHomrEC+UlNpnT6WVCtiagw2TP7eEwQo7O5kCIeepHnwY6fyM
         aHYVA5xfbCpbzMSueashji+xkh6TgNAdojiZ7EmN/lNGLoh5XUfmMl5s+dpxX6lvuT3f
         yF8OxJaMzhYE6F7pgK05fj6jc8d7l8BGh9z9ASQen1AcFuKhHUJcNC9dcNgUAa2bAmG8
         uvkw==
X-Forwarded-Encrypted: i=1; AL+hErEt7tLtukRI41r8qGS8blZqwoL0SbQWO1k44mO6ETTrTJ2vG3SqoPv5OphFd971FZaM8TkDj9uV7A==@kvack.org
X-Gm-Message-State: AB4q+uFTgz3rHLVI5rkAGZNmXKlSMMz2twWiahfBFh+j5CWgnko6Tb3r
	fp4AQc3vWcoZIqFW5Zs09mknaR/ayRPKc2dDoJXvpdb/4xH7wc9uSK9egb8p0gyMzUQ=
X-Gm-Gg: AZFdTZdXAc7KBm7RMy/eq4hBxK0KyJFxkbl/dY6Bs/OxDdsbyRBR8ReD4W8sMbGRN7y
	mzwFsPck0jui8qTiA9bT2cC6fjDYmFt6NvxkS9wJfsfONC6CR2XDHI888HcnTN/SbEvkh06e0OF
	REYDAiWydW+PYjLJ9wCPWoeEa55cixY/QnycA/cB2M7Xmnr28/cZa/LA6LlRSDXLcBgSajf/VRq
	GcgHo7KVe25ENzBT57Ykso044Sbiy3sRi/XyTgGfuXkH0Y5fUxpCqONLdnsvOKBHvmdfGpTKyYd
	x9glBddx9ZVGMszjtXCoktAuhpM/os5TuXP9rD8NcNIlsrR6z3PAiILq5Gxz3DPDE9HynhYQ7zs
	V80IaNWoShqxz0IMbD/zv3B0qiYjrctejNHVvtzenuDarOGEyUhVyJOLFZ7Ni5A9ypWYB5YLXbJ
	bvW5tY7N+mpBy62TBaE2g4vTTjKSPb4TNgAeLo+KLngYbKWpBDC39rfw4TKAogGapEGitm1xDNj
	EZLZIgUNn1meZ2rKFzeP8bFOVtZ7zX3yDGYx/UI3bH9mZjZNZF8FER/+1nbJAEraV0Jrvq+sfhO
	ZclDUaozrFT3zNqYUax4xQKfH0HrGeOvDW93zzgH8e6kGmTEPB+cUUMHf7pvTIJ6+yQRcVLRvur
	SNX9l3y08Sh3hN2oq5nGanhpibYE=
X-Received: by 2002:a05:620a:1713:b0:94a:d0fb:36d8 with SMTP id af79cd13be357-94d48d721e7mr718666785a.34.1797446302423;
        Wed, 16 Dec 2026 10:38:22 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554674sm234252085a.16.2026.12.16.10.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:38:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 5/8] sched/numa: separate VMA placement from scan
 continuation
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, linux-mm@kvack.org, 
 kernel-team@meta.com, david@kernel.org, liam@infradead.org, 
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, 
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, 
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
 ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
 ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
 lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
 akpm@linux-foundation.org, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
 ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
 apopple@nvidia.com, ljs@kernel.org, surenb@google.com, 
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, 
 yujie.liu@intel.com, raghavendra.kt@amd.com
In-Reply-To: <sashiko-outbox-262376@kernel.org>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-6-gourry@gourry.net>
 <sashiko-outbox-262376@kernel.org>
Date: Wed, 16 Dec 2026 13:38:21 -0500
Message-Id: <179744630109.1830275.5786274129522434891.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Queue-Id: 57F012000B
X-Stat-Signature: 9f1i5krypawoh4ftiauneyd3jkycbq9c
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797446303-869490
X-HE-Meta: U2FsdGVkX1+FO+AZ8NczTyErnwsgL918RNbnUoID4rVDVmwNtExp/FGx0WHzD9RvpfS70bIH9eWTQVETzU256eAPCo1espRZydqhrbTSi5JTi4krdnUV2O4T5NSXR6lRkc1zDRVbjJ7ov4XGLO1nTXtPKjLvbvjjaD2fjuxzKRwSpy/a7v4VSFpRpXouDKLtLdPMyLjBnmIq3k0TUvHxBMDfX02IFCcPMteoCWx4NPEY0O9Z3CN5jyXs00zG85dEQ27ENkJP4GojpTLIvWWS5t3HuaM7QWGMXL6x9SQ4UyvHcgxoPbMS8OPRTXGK2/zAzCDtVXZUcsFk4U22rfEbuHklYfVqv+fFMHrIddNYiDRwH6KDN3YvlHWlK54bteFGWFHkAciyl+LylBLa4BS/OJHA+2oOvbK3QCzTLVcrVTCXkP9Hm4AnJvN2HXi09TbWO5U6RsQKr56HkUHXNJa5NbTDC9omh2h8vMFIHALuGK7CSsAFAXEwa8mrDmkMmOhSbMvodt6wyHgSje9u0LfH39/SkoPJc2N75Vcr6s9VwS6uvVSDOpvc6K0ll69gjxtc4aWrWOG7+a5UjGCfzjTa9yd0Pk6FgLbdT9/46WHQHYHNnXIm8UzI1xo+5X9jZ7GLIK09Oqig2inHxO1iVclnhoIuRI6o4a3H7P3MlBDZlP/TXw73NKZ1/JVp8Y7gnldJuXd/IjaY23KmU/1pN165NOnyKlOMvTMLUrMLvi8ya/nhomQdraV7cEU07xevAi988noyzaVDUkcBk9O/csRVd8GLdRpCR/ZEpeo9A+ohQBnqrx7dtdhYliJJQ2kETZtM9NXqvH97G1+CZvQoc2Rb3gmqSi3Qmo5X5TaKJplzFS4avTBLXL1zlUwO3bjjq5VnX2Zbgx5zF5FME3llNGlnhW+mjCkZwj26tjiE7wim2dcSzPoUP4skTHRLze71Xn0nV5nJmH5RbzDbJKIPxFR
 ae3cYsAo
 CH5pMlPyeDJ372Vxg3dlTxfXu9JNWO/Q3HyrkTPZVxndha/PkD/bJXju6egkuqcItXp6WqFkeslc7YorY3ZvNGVqw/pJ6xcwoBXzjKCoen4gmqtKchvWJ3Y3Di9z8moAQp5ZSjHGTb0dtk/xdcyu8rAJ0PFcZB10u/wNsEQJlV8KZjNXepSc1khaNr+OfCW8BR2OZzudSHKZr4yssF4ZC8TAgqww434SfnElUUStSOobBQqeOBOs3OQ8LRtjNFk/qYp07H0S5lhVeI6aPX7XUYByIxrFUsU9vQhA16LrdSismLyz42Uy8aye0uHEwC/AyazIOdCN+2ABaf3d6UV8WVwnPtnoHY1m6QGBKXLr497OoZukVk0nawRPqxYBlSeh0CgU7fGn9rdAFQiNP8TdbNeaLD70lJp3VoYUXU3EGNxIZ03w1cpSzS4gBxlpWkqZVGv7QKt7bdqzwGmR7FzBCWSXZXLUaem7cCDF6tGcX1WoIOloLQoMKeUY+sD0MdPZaYQQYht+cnO/pAFuUjOlNrchnAj11+WBO3FaGIioySH7jp37rGCRHN8yPLwIqsZH7sElmrPfF74O9kKHPMXvVxCQJEJ/4VtmqoqLLlLHoAoBI/JfwrnEbVRrQTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 02:29 +0000, sashiko-bot@kernel.org wrote:
> Using READ_ONCE()/WRITE_ONCE() on promo_only and mm->numa_scan_offset, and
> computing scan_started from the thread-local start cursor
> (start > vma->vm_start), would avoid both the data races and the out-of-VMA
> scan_started check.
> 

tl;dr: ack for next version

-- 
Gregory Price (Meta) <gourry@gourry.net>

