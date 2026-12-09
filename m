Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97529606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rUU6CrEi
Received: by kanga.kvack.org (Postfix)
	id 887846B05B0; Wed,  9 Dec 2026 06:11:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 837B86B05B1; Wed,  9 Dec 2026 06:11:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74E266B05B3; Wed,  9 Dec 2026 06:11:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5980F6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:11:38 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 569E0160356
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:11:37 +0000 (UTC)
X-FDA: 85524179034.21.19A6E42
Received: from mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	by imf13.hostedemail.com (Postfix) with ESMTP id 21D362000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:11:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rUU6CrEi;
	spf=pass (imf13.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.152 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796814695;
	b=uZgbMM/lZh8oIk1SmXddU2kbdQ/UI2f7aIFhzOEyfWUCwaHU0BA12POfsxn9nDvl90c3wj
	yCyHPb61iLiwWCFZ4nywpAUE32o2tQYgSWueBuCTDk2lXEIdfzuW77hkZJVMDnwpNNepkT
	qrXR7b86QFj7gbH9mWv4qYHmL/M3dqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796814695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OWQlgspHQmHZH9znI0VBdW8Np6LFJImYQEM6z4QOoyo=;
	b=x0bI4WnNByf1TMh2U+40/9+h2Fqc/7/RaIQKZi9GYs+ubNOyL4Ou0wFt/WQeE4FJzskbK/
	YhywvTUFs+gPPDZBTeTFKnQRLPU88vhzhO0ktNCMxHWBinLop0AhgTGDKfps4fa2dedIoM
	t3bbNk6ckSWsN6g4zD/Iyxx4PXXKa5I=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rUU6CrEi;
	spf=pass (imf13.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.152 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=NoxknSrSrVslFQrjuieiXLflzk2m+TtDxGYnfV6JjPo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796814692; v=1; x=1797419492;
 b=rUU6CrEi1m3Mo37r+wTdn7cl9hZqlqwdKilUHDKqv6UiTrKySSvdDaYkPRxbYjPc4A8BZyo4
 yPjB5sUvDQ6+w0S2QGQyzPECuU6d8JmmxFlNH796NjVUMfExdwtBznxo76R2NrqJdLhvBgFQWRt
 1AaR0iUHUkbabgrbEwfcPbZA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 847ff68eff2e35a6;
	Wed, 09 Dec 2026 11:11:31 +0000
X-Mizu-Trace-ID: 847ff68eff2e35a6
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: daejun7.park@samsung.com,
	akpm@linux-foundation.org,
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
Date: Wed,  9 Dec 2026 19:11:23 +0800
Message-ID: <20261209111123.4932-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
References: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 21D362000A
X-Rspam-User:
X-Stat-Signature: q8uyarg7sxybyg1fi4zad6yiueqbbo9j
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796814694-433854
X-HE-Meta: U2FsdGVkX18PNA3isIKUYVC/g13pqCzF01Mwv4rgOKbKxQbFn3OT3+Sbhpdaj6hVYnM1J2rVi9oK9uE5+J/PyVeH3yCcykD1Zi4CbrgU9bl9up5VrjR68RtgE3IW8VHU39Or0LsrzTjUABf9GbluNFlgtcHMSAtDaGjtfLRkAyuaHDhYei//D1EFiLhF0yqWI0vCanilSfjmEGQcgWSky6W7R4/GsZqjiqyBmoDSH8oPrCo37Vz/G7o4DonL37EG03fiowPTdqVkv59bjGGe0OmUUsmTq1uY/6hOQo2jkYuxRN/y1g0eG3P3pnghq0QRYaD2U8mMx5d+6q/sw5hMyLieu+KpxhtsVOk7+h4fuLcIvca/lZgmQ4IPMLE55U4K1jG/kAK84hBWzv5GlcmIsXH9OEEh6tK6eFZyaUBPT8Sw3QFwzeg2lTYWfVIgrAzTXIewHuUlmC2oQGG/1chX6G/8m6brVL2d/hWDPYF8q5MVISKSOlcIO+B/2410VDkW0IrIzyUrwRoxskUDm5aIpwlqUj+grBY4ZPAJ3kU45CiNtfBO0YvGgkchGpM9PpLBVig2DxtLgrKFfzSrVPmjZRpoueimGqLoWQuQsfBcs5YkOCRvNLZkQ6JdFfv0x7Ob4wBr/OffDm6LDS97ZRUGsycedFPVeTFz5YlsIcxauND8Y312qXeFTxRddddz1ZX9maxd7Xy5qeKXBMYR9zFo+3quixHhqr35/6Pt0mmO6dsJUXEewsEC/bHCeytfzKBDjeDTE2jgtRfvlq9WH1GorYxBidurxwxuW6yUZ5zJMtAuYntuM8rqQ01xx6mHE6I9iqiLv9DJK1gz4arlvNJi16+ouRtXb/yNTmPLJqHVclSB4LcvpjYM8RAeKxNIkbLxBIJMMcno3UvLP3Yb3CffV+6yklYl6TF9CkyA6tgfFMBGNDEA/2+5eOrnJzkTmMtUs5iHV0SzBQFhUkaWPvB
 pYo0iRq0
 AHV72kqf/kWmNhCCsfs+bfEr/mImzkQ4zxo/wng6N9/stHMP4CpY6rQyzSd62LJTzDxTGyzfKl3Cj6eRKeG/ASJi78/PI0LPXbMjDDahTk7sBMouJGULrW6zHMyXaGQtLhj8I7b1oWIqVkIpJqFkLWaSeEhgFm5rOkPILixMdg9IUtGcqAjzmK21I2wzqHFK4VcK457bmPaMc4di0kdv/ezNMSx1gRzARKX5AO+hQD4NcpkirBOakbV3bhz0p85MoUIXxDxy/2oBR24g+dRQc4mI57HdAgy2JZ7jyQNjuWxKOkf9QKWBOezzCyILppJEvm+2fXAAK2wzJvQzFCPOOLYYciNxYG+hRa1HntQp/Zqrr+v01NXlXWik4wz0k4eGs2zcaSghvDCGBoQZlFy/ATei+wZs9Eog5m3BzdBluHcDUOabXSxcbxyqCydSMAN91VTq7DJ7meiT1IU7gLIL8Nx91xA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 09, 2026 at 10:29:16AM +0100, David Hildenbrand (Arm) wrote:
>On 12/9/26 03:08, Daejun Park via B4 Relay wrote:
>> From: Daejun Park <daejun7.park@samsung.com>
>> 
>> Reading /proc/kpagecgroup can oops when a large folio is allocated at
>> the same time. Reading the page_owner debugfs file can oops in the
>> same way. Both need root.
>> 
>> page_cgroup_ino() can see a free page as a folio and then load its
>> memcg_data after prep_compound_page() made it a first tail page. There
>> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
>> objcg pointer.
>> 
>> A PageTail() recheck after the load misses a page that becomes a tail
>> and stops being one in between. Instead, decode the loaded value in both
>> readers with memcg_data_lockless_objcg(). It returns NULL for every
>> value _nr_pages can take. On 64-bit big endian it also returns NULL for
>> an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
>> folios charged to that objcg then read as uncharged.
>
>Why not simply trylock the folio and avoid all that?

Wouldn't we need to get a reference on the folio first, though?
page_cgroup_ino() can be called without one.

And folio_try_get() would miss charged large kmalloc pages since their
refcount is zero ...

