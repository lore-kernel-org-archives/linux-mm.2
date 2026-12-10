Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F5B2606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RURwS/JM
Received: by kanga.kvack.org (Postfix)
	id B63BC6B0957; Thu, 10 Dec 2026 15:22:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B149A6B0959; Thu, 10 Dec 2026 15:22:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2B3C6B095A; Thu, 10 Dec 2026 15:22:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 576236B0957
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:22:23 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 37470A84D9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:22:21 +0000 (UTC)
X-FDA: 85529195682.02.3F505B8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 69457100019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:22:19 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RURwS/JM";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796934139;
	b=6isyfIoYk1ItevX56ZG8wXTxABqwQsfJyte1dpRjRoa2cgpB7fX+lJZyo7PBWdeyXz6oBd
	WWxInXMQqcMaQqBg7JlElbp3edRCXBXhtdFAX/ZvcjMU+KHyLjegWaH+9BeM5M9fLc9kMa
	P49VOG6BVNDJmcV7dvFa3VMoGbjFUH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796934139;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZQX2eHpOxcRT73HLRa3d6hfQY7UO09r9R2F5M8r94D0=;
	b=AmVROGn/Nri9Ml9ElxgzpIIqKeWdEmOxW78iP1u63BBYsKN08jRqrhSjIQS8XQgL0FJqYF
	5f4QjC8whKNn+2EbkYb8YpT2WPOocqIcKB9w7XSRE1uTq8yXWbRVaJksgAIj9TGOW0FjL4
	mAHdUT9L4NDVLEDdk9sqVL7VfItMZQw=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RURwS/JM";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D8F7F609DB;
	Thu, 10 Dec 2026 20:22:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C4C1F0092B;
	Thu, 10 Dec 2026 20:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934138;
	bh=ZQX2eHpOxcRT73HLRa3d6hfQY7UO09r9R2F5M8r94D0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RURwS/JM/khcPdnNVAEwlZN7qj8wgLkCS6oP27Ql6Id+Yh6g6r29tJ5wAXHmU/FmF
	 tdcSy72eNM/ncKcQsEr3jMASt2/sGxHDv+46B4S2O+YUIobMIgxd89iqbIGCVlZBsZ
	 zsaFB/cIkJjtorF6uzPkEhOVjh9rftWiNkK0e8b46PCFwtVcxFFBWn/5/lA7HXnVbB
	 omRZ8gSW/Mgr24KsyD2jMwUccd0jONzMmNkv6QG+B3Uuqze9Bgcl6b4b3jPqr+70p7
	 xoPeJXHk0TGApL4yjJx4HwbJbo3Ylz7piGU/5WQ4pcnXGGcKt1rR9QSOmH7472F5SW
	 s1Lv3NK/JSBqA==
Message-ID: <3948a713-a66c-4b88-a748-b0062bfa05ce@kernel.org>
Date: Thu, 10 Dec 2026 21:22:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
To: Jan Kara <jack@suse.cz>, sashiko-reviews@lists.linux.dev
Cc: Namjae Jeon <linkinjeon@kernel.org>, Sungjong Seo
 <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>,
 David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Darrick J. Wong" <djwong@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Dev Jain <dev.jain@arm.com>, exfat@lists.linux.dev, linux-mm@kvack.org,
 Chris Mason <mason@kernel.org>
References: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
 <sashiko-outbox-258359@kernel.org>
 <cnofr2t73j2gcqvxy6xdr6kxntveor6gskrp6o3wfglmapvwd3@b4srihynhybn>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <cnofr2t73j2gcqvxy6xdr6kxntveor6gskrp6o3wfglmapvwd3@b4srihynhybn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: mh3ii57y5r1x1iqkkafnhb5s51tqhsa1
X-Rspamd-Queue-Id: 69457100019
X-HE-Tag: 1796934139-579225
X-HE-Meta: U2FsdGVkX183YIZOvcXepUaghv563bawzWYIqqCgDqBgvxjAG6T839a+vM5Ip0hTt/VpMie9FJvzqXAFUd4by8qQK//XXUz2HX5XjvCz+UHDlj36Qs8MyuyW+4KHURcw2baJtKVjHHADKjYYWgmfLoMJcL4cw2yYkdnlvDBfLBQy/NH7vaHKZWtOHR0N+N9lMM+LYdUQ55akOwDJKe2giQMFy4lwth5nDIpf3NzgvkYVvdLeK15roeceqvyHkmp5MARAxF1wtkKoiruQyCiGoLcJ1rH5TIz6gDpD2NmzWEhsgsG9r3ZQNCgLSXY26N6JnCm8bHScBhJPqGkj6+1PaNM5btljjpaHvxz6el+nAfKOaaEB9r7olblwGD8zH+d39a8U3YBCERaFt9cYK7URWnTrsS9TPJsCIN1I+igLFBMiCWAz9ORW6VWamGmoLNUb5gPAzyFSO4xXmWuCJh+eeIaYua8vyB6NB6l0p7iiPUE3q3iCxADiODG3qAyuGlOzXHOmEK7PmBQOtbagb9+Plxnj0ngSEogSRYv2xPn3GwV1zawUg27LgjWYgFUnMnZRmnRr4Uk74pdwtCcY6xtKHBtKIskmSPjfNnHSyJtUTsRTZUI9GFEwLCHQh26cVkQP6drb0ipjbqbjeunN86PIChhbDBRp88heScJ+j4Zf3G+w8BNcDknwyDtPoCX3ew7k7m4siEFzhHQNl05OZ4F2J876P9DlQPjsWk33VFl4qa7e5LPpu1TxVDbi5KV3CcFE9/FAjLGZeztcVxscgNxDK7qp3YoKlSL1vVfyyf98H86X5VvMqFHJrcAlwAs2vYEO2Up3+pn/Y4HDszJvel6etxihcVez2H1xsbBwhjIwOk9SUj4mJPJzOkgaig6CtGNAl1qmK3CSBoyPSdaNGivjIbUlGUbN5QeOGUYZiensPl6WFBhyzSzMXESZPV1EiBxrcVXEJAwpL0C9H/2YUqO
 +b/T9uRK
 kmxpdExMNt1ovk7jJzjKUhn/IzzQC7Mh/C0+e84wyFm6IDdsqiR3W6/Wo4K6rxXnomS7fEZFK/WmfzRE8niAz9YUkHy110RlvWY0EHYHhHUNQu3Qd0QXUJ5J+2TtRwdfVEHDUB67mjwb892yeAB6TMPdehXbZH7z42Q9GarFZhIS3KOMMsqXIaA/qWEdkThv9sgomFoOYqZN/peq8Qesy0bBeBD3J20hqeqQBwGjxA3pNrppfrtAz0R93DxsSxLpNd3EZm/0I4eJpYx0YlnLLMMugQ/pfNuS0mWmzKgRPl8ez2OFe1/K3FEe2eU7t9vBgClurVkB9MnEYD8c5LCviPEhASuwwHe2bch2TsWFg61lHrX3CIlkgbvyOchnucF7z6D3syvlRRaTUak0G0E5yOwoaTLeY2CtNRXe5lPxnwWHPy95RVKx6Dt+pg0HPwpRf1kac1Y21ZBm61ivTIwRBzSGlY71ykt9Kf6adfaOpqa6imk/VO4tfIdnszH6NvLCDmrn6TESgwM9z9CUF8GMfY5xH1sk0NrNYadIncC02t+lYx4g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 13:40, Jan Kara wrote:
> On Wed 09-12-26 09:13:48, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 6 potential
>> issues to consider:
>> - [High] afs: AB-BA deadlock between io_lock and folio_lock in
>>   afs_setattr_success()
> 
> Might need addressing in AFS, didn't look much into it.

Ack, sounds independent of my patch right?

> 
>> - [High] mm: pagecache_isize_extended() races with mmap writes to zero
>>   large folios
> 
> This is preexisting and known issue. Basically the argument is that the
> syscall extending i_size didn't finish yet and so userspace should not be
> relying on file being fully extended (although it is true that some effects
> of the syscall such as i_size change can be already observed through e.g.
> statx(2)). It is a bit ugly but so far we got away with it...

Thanks, ignoring ...

> 
>> - [Medium] mm/truncate: signed loff_t overflow in
>>   pagecache_isize_extended()
> 
> Yeah, I hate how these overflows complicate the code.

Ugh, let me figure this out.

> 
>> - [Medium] mm: pagecache_isize_extended() locks non-straddling folios
>>   before size check
> 
> Nice to fix - this is basically one of the comments I had as well.

Ack.

> 
>> - [Low] mm: stale pagecache_isize_extended() docs in netfs_library.rst
>>   and ntfs
>> - [Low] mm/truncate: open-coded mapping_max_folio_size() in
>>   pagecache_isize_extended()


That's the easy part :)


-- 
Cheers,

David

