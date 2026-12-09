Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6CB4606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c6gAWvVl
Received: by kanga.kvack.org (Postfix)
	id C07D66B05B1; Wed,  9 Dec 2026 06:44:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB8E66B05B4; Wed,  9 Dec 2026 06:44:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACE6B6B05BB; Wed,  9 Dec 2026 06:44:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7DF936B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:44:22 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B2739A0326
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:44:21 +0000 (UTC)
X-FDA: 85524261522.28.A4BD924
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8F6F640005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:44:19 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=c6gAWvVl;
	spf=pass (imf27.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.51 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796816660;
	b=n1K0TSHz1vVirpJ8HTIGN5aBAHlEmU0z9Jk6TVCa11ueGzeKkqlmxk5+ra04s1QrrEsO5P
	cInDn0T+PlTaprcscETn/mBcK4g+jJtKs+1v9KNrZlq8ZBHwyNCWy2mPojhV1hnegcsDsT
	UPofL8TQVGSo5jLVwdJAgYY+dwPgl8A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796816660;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RqHnvGu1Xiwv9avqqEeGCTboMFJmgDxGqnHqp3zlrhs=;
	b=eLrBb5T48GCwrPN82Hu+tJo5hE85FPvmbyUkpeJOf1TOj//X2fSAuNKXL1FdhaR/8VrldB
	51Onbr21yQOAUhaBs2w9IHoSae1bChGUwFQupfMDIf1jb5nbm1HfY6ffTsjQhtr2v4XqMO
	F3m+50QZa0J4pGm4YerbD613KbToCQ4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=c6gAWvVl;
	spf=pass (imf27.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.51 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YJFmSZTjCniaYJWjez090HM5s7EOrYSIQ9vUglv5ggE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796816658; v=1; x=1797421458;
 b=c6gAWvVlaerDAmBc/dxoO8iH3bV2bBm0aZRqiEneEfh9TVhVwOxm0/M3/xouFVJd4w1ouIMx
 mtazJsMyMUboY7zB+OK8fcuTgMiDYiIzl79rIJ9Q7D/kdH0jGAa+mKMr+LlW2rFnaQvu5uA5A5b
 RrTnxnpqkgQccmw5V8Hov+Ak=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id da972c7da74f397e;
	Wed, 09 Dec 2026 11:44:17 +0000
X-Mizu-Trace-ID: da972c7da74f397e
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: daejun7.park@samsung.com
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	willy@infradead.org,
	ziy@nvidia.com,
	kas@kernel.org,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	muchun.song@linux.dev,
	harry@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	surenb@google.com,
	brendan.jackman@linux.dev,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 19:44:09 +0800
Message-ID: <20261209114409.17166-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3jke3unwpgo9u3s8xr465saqai6xccay
X-Rspam-User:
X-Rspamd-Queue-Id: 8F6F640005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796816659-838789
X-HE-Meta: U2FsdGVkX1+JiRCY2xvHCl8YOdB5haSddDpbMak4BInu4J57/86cu8hA1EO5CBYkUmBxBfC+UHITaxzVxLe/i+rKuaaYx6i+QcgYV1WoswTQp6GcJxBw8M2nM8BrMQV5IkkCx19pA3qDz1ECmL8HQyAnMv0klcBGxJzer+Id3IM5HYoqq7Kmdgssud2aI94wRRohXh/ugfWH95OD/7ZJBgzX1QcWmXbhBqQnTXBhqrYnPbafSf2+gwe7Td3MP4JXTF6QyGRX4DUz56uIJJKjUwTmTibe8lJF31wTj1zR5/d+w+mmfA9PklA7oF0Smf9GTlD9/4yEjLMVXLt3KNzCIRYcfVTO51WwxQXyM7ZJRSAJhsdweH9H1GA2C7lI5zDQtB9EgdhWcxSt8++u/sIS/dxPTPhuQu0pUK1WoJu+W6aJOcYRgAJVKo4aKSUTYRMiD7sHvMMKzmoF9r9Vqer1S5ogf2YsFiythHWP4S9TOQjz1CoFvgMh8PNadEOW2uWijgECpi+8TvSIQxTGwG+GujHuBk5mtG6QRaB6z4vbUI4gVxe9EsGI0AsJNApMiWC+G/3D8/PRp6mqAURgaO8HlTzAWnLdQAOgRKDgv2uT5QLo1x36ITgo6Syx9x62v/Y/21RTbDww8UMM41g6UkMxUxwPa4rOTH8MhYy5pmqaazAjFHcMR5pmKroR+KaNOA18rPzkRkKRKYxh6fGyvTOO5wMyl4wx2RxpEMwi9IE4CR8k3nHwbEp4S8VKfuehfbdW9SajCfD+dLPRkyAKGHQu5RUtL5sLTzqrYVEMf8omsKyvlilm781Utq3FcamrXzn/NevDEBSQZI/iUcNYx70caNn1wVGp34j2q+i6BA2dMLzBRLJCDh5deugb3JR6xrPI4/IbtwkYVuo07cVsi8r0P2HxcbWY1bP60Y+CvLnBIy8eZmOYsdSD7Re+hAWh+w9h4QsW09nlhUSeR7gcDwf
 pvUhQQIT
 Us19gW8vrFEFmd2P4KwATMyFtpGlV79G8x9Ubq5p5Zk6DHH3jc6MUmlDqn7ZeN8BOln2BiwGfwRdcEO05gjOd/DVJ52SjWCyLUvT6olveZE2SqdwqpwbkzjXI25qDNjhjq34UL5lf2XlNxpBO/Ks/7Nt5Rlv55WtkDvpJ+cwrMtl3BjDMAMhCOEfmKSJskYrAvxZy8mizxjUC72wVvqDOQtagqEHeC5z/1aDQVwgVgSmHKV4666fciGBBL3oe0ugF4kKXKzNqsTyjANdyiY9eWG1BmgJ6haWrCTMtynUF5YhNaYfrWXwVusDb+bFxEEknjV1a/athhh+wCt1gQOV1onGEgK7IiVLMuoAG7AHvlegBT7Vo0L1tMyT4yw3za7/9xPvff6naeNYqaG8zW447SHYox3Qd/ePX7CNfy/Z3/Hoiy2e7Pph1Cw+XjNK4hu1pDiWq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 09, 2026 at 11:08:23AM +0900, Daejun Park wrote:
[...]
>+static inline struct obj_cgroup *
>+memcg_data_lockless_objcg(unsigned long memcg_data)
>+{
>+	if (memcg_data & MEMCG_DATA_OBJEXTS)
>+		return NULL;
>+
>+	if (is_power_of_2(memcg_data) &&

Could we start the range at

memcg_data >= (2UL << MEMCG_DATA_NR_PAGES_SHIFT) &&

The smallest large folio has two pages.

>+	    memcg_data <= MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
>+		return NULL;
>+
>+	return (struct obj_cgroup *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
>+}
>+
[...]

