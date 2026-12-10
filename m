Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BEEF606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfGp6lEd
Received: by kanga.kvack.org (Postfix)
	id 495EA6B0967; Thu, 10 Dec 2026 15:46:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 446C96B0969; Thu, 10 Dec 2026 15:46:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3352D6B096A; Thu, 10 Dec 2026 15:46:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0FC0C6B0967
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:46:54 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8A1A3A08A8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:46:53 +0000 (UTC)
X-FDA: 85529257506.28.8D6C0EF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id B334680015
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:46:51 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jfGp6lEd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796935611;
	b=YSGffPfht3EiDt4Joy2idlVs61T+1rH6YDcMJIE07h3SQcDIDC6iv/9pjl9W4u2Y581PzX
	UwGp/Hi7EdctBcD0HFvdOfa7evDTynky+D9bgyPC7KM10zyLNblnTWxtPkV4uEtdSKtm3i
	0K6pVvEpFjeLEECccRVqwy15T8dfM8E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796935611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AaOECcparZg4aP9x4cpup5+hHDhjA7W1HGk7VleRsq0=;
	b=364K1tsxn8jJqDqVax2LtUYNXD+JtBbDNQTJmKXgg/Pb6PKR8Y1nHxQokyaUw3aezmw1pG
	Vgg2Qf49br+ZdVVcbJolSnVCZDl6H/hfKCg3v//4Z20vcdI02k7me3JpFs7ksvBMR/RiD+
	c2Nr1Us/AquchKCsjtLVTs13JxVSxic=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jfGp6lEd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B60060CB7;
	Thu, 10 Dec 2026 20:46:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FA871F0092B;
	Thu, 10 Dec 2026 20:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935610;
	bh=AaOECcparZg4aP9x4cpup5+hHDhjA7W1HGk7VleRsq0=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=jfGp6lEdJQMg5G9Bk7Ex7vLLj2g0Ehs27eSqbZ3XkGCSUT6YZhp7OE/2rBqaJfkw0
	 +84KvB+wiVzVbG+jNGnITiTR+bg3z0f/sBkl2rGL04OJkGoFIeTffgGNGk+HgM4N4I
	 WjFnJc7uRmFA3kzgQh8Ujuh0jWun6okV2LuDKT23rXSnybrTxFzGbvwFPCd28tQNfD
	 TxV/3//mk4gRV4HjQkNvQv/2ClAeFYDh9B8XT+ADmfmF/6jGSx2zssjJojKpCZoFmk
	 kOug7bS0lmhvpHQ+sJmYpO630f85I/6ce6V8waePSKx03eVI1bTGYV429f4fC6cqXC
	 lspCHE8Me+8qw==
Message-ID: <db4fb115-188a-4c7b-8603-7f9892703694@kernel.org>
Date: Thu, 10 Dec 2026 21:46:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
From: "David Hildenbrand (Arm)" <david@kernel.org>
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
 <3948a713-a66c-4b88-a748-b0062bfa05ce@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <3948a713-a66c-4b88-a748-b0062bfa05ce@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: k4d63taankdx93yw1bnpzx5k1wubhnqb
X-Rspamd-Queue-Id: B334680015
X-HE-Tag: 1796935611-883158
X-HE-Meta: U2FsdGVkX1/MPChzxHQxfbPrv3Adocxa3QTkSbWXXt5o65r5DnwTN77PFDD9d3PVPfOsD7lzX8sDOUmToLQfzm/eF3c92hj129UnNZexz0sEKQdEytHyIThOYDPIPUnHCZjl3dhAPlCkU/YMHmFGw8c/feks7wFkc9xMw1xyRLo9DgOK+6tixrUa3DCHtjPtYupJ3+UjRJCT3RgaU5k1CA1uH8EqKUSuM5cWPZIKpRGlpPWEoVV8DXqTa/4kdzsddg5ZOplM4Hn1wXRtWOUOgg8VU9HmD0RtYX2BB3cIQKBH3WvUrYUuJGW4HyawM6A0WSwGD9jG+AZ8PPqrSlidxFuib5amUblWW/TwrayxO8XI1t94ZD4LW98iltscknVfY7vHijvXavm1nkNw5cHB6qtYIrpwCQFq80MOR1O585+i2gA8KE+rpZOPWkWjdSQc+/39I7c444aNmgwKgizuFRrxEJiC6SoXnhCV9A4PaKx3byUJxstcMmmN3rET1sxZxmkdRDE8KjgUGWuRoZdB0grxHh7CLYD+ZyBlzNOHA7R0i7/90qy0Uaw2yVfd8j508o6Le2h/8KujKRO+/2JgowXXwltW65gx+VyXSjF7EomP5WlIC79xrOC8XB5vRIls/f3P6u9P/7cCYC139rgmtUktjDtgcVdke7hdlEMFlld4+dZ7GF9cZp5mSVfrLxXl3d6PzlvS8kFUBR8F00xCS37R2ynrmUHyyMkHs6b2yb38vWEtWpvlfZXTYagqv/QdOOVHu4qJBYzIhiOcd5ecs/Fh+vfKYwXxpHoJWibsk2WvNg8SmdAcdg18EQ8OoqiLvq4L6h8P13HnP4BZ6B26w7MQXqZVj1/5id/L6XpasZ/z1hFzIMHZTCLzMO1Ph2X+CzL7pBMgPBvRW1QMuCjKbEJMK4CNcpcz03+cyw6c8avFhDbt3imdims8HqxuJjAP+pgWfn4eGSRELmjk6gq
 k+PcvxBi
 j+aymc2oZ4nqG20m3+o0GVTNzzYTFNrr0aU3oFZNMI5SuDOA4Br2NMpEDTuZNSAXZdF3Dv6LwimHAm4UuaVQZdNv69qdPd90Eb1wxcxMO7TD4VSSiy7U5EVhLY5+1ikC14hPQweR1UtgXUBn9Jg379D+ZuqI68IXxW38FUm3qmXrbbRyN5MwMpMFj2j4NpAvEKiGGD/5YMtGUxiQaMn8EyJe0uCEAew4dhwkbp1mb+ub/TjpxCew7uwQO0eOM/Eqf39wEvXCAJHOFnzjXwu1y2GNv0mucE5u6vdzFtABEvd6PCOq1Cqo44485Fp5L1pRd5ttJxOFm9s1yVqD93ucpKApQf0icGJ1uUH+QlHA8IpxbMKz10T3EGl4RKe/xPbXRn/4pDE7O1D1RG48mJcL2ZW48GoQB7U+WA1Xl0fEJMVjS7nBHcows0krXMVe2GNH0eu2PYhxQI/gAz2kRUcT4TI/yiyAgZTqME2lPxb+Cz6lLFsPkY7V6cytVGcKi3HxxxsV7fV2CP72Pyvj9z0VUK+PSqWLQ8PkRmmycDiGVmG5QVA4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 21:22, David Hildenbrand (Arm) wrote:
> On 12/9/26 13:40, Jan Kara wrote:
>> On Wed 09-12-26 09:13:48, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 6 potential
>>> issues to consider:
>>> - [High] afs: AB-BA deadlock between io_lock and folio_lock in
>>>   afs_setattr_success()
>>
>> Might need addressing in AFS, didn't look much into it.
> 
> Ack, sounds independent of my patch right?

Ugh, what a mess. I think we should just remove the call from afs. Seems pretty
broken already.

-- 
Cheers,

David

