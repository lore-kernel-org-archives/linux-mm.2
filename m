Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86535606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cq46vWSj
Received: by kanga.kvack.org (Postfix)
	id 6F3556B05B5; Mon, 30 Nov 2026 08:31:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67D0F6B05B6; Mon, 30 Nov 2026 08:31:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 543A76B05B7; Mon, 30 Nov 2026 08:31:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E0C0E6B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:31:14 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4C957A8796
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:31:14 +0000 (UTC)
X-FDA: 85491871668.15.3ECB720
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 38ACDA0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:31:12 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cq46vWSj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796045472;
	b=2hIlNoCwcvTSk7ZkzUJsfim0KJxd/L9tIPjsPgPuhogXU5azBIK46LT3zC/34WByBEE083
	P7ZsZ+z/rOAu02cIzFr15shXqCivSKIYpkOBoZ+l7sKj7M+rSg6B8HR8Qpm//LixTh8Oos
	aqaLRrB8hFPdJwfi7vko8tnCu2UHNEg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796045472;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x5KlUHNP87IvPuQ/KAgAmacWJ2R55Q2FfKn6tsjD0Kg=;
	b=uJG4CrhCnoh5Wwj32xprIzNffqXRTSEPbjuVN6qjTJ4E7bjWgAJUHXaQN88nnH66oitnY8
	MFyQlWySQtisg8AHSz4J6wOYaY+o0E24ku7/D6C9+3whtaR18T0xPvUm40iSG5+uQ/M9oV
	khfAAKd9T4/WS2/Hx8aYS3Ok0sPjppI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cq46vWSj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5874D40C36;
	Mon, 30 Nov 2026 13:31:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ECD01F000C1;
	Mon, 30 Nov 2026 13:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796045471;
	bh=x5KlUHNP87IvPuQ/KAgAmacWJ2R55Q2FfKn6tsjD0Kg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cq46vWSjMm80elXPyFpcP7Q4ydodVxj9CetBTx5PEK31//CdymKBFGwF7L2HaXods
	 IqkJUWHvzhkbyELQjjCWRtJhJ7W/zXrq7N6U24Tj+zf7NJucDyF9Ur/PYqkiqc8ICm
	 xSH8aPFKstEaepCKyrUktJ5+fZU9uQCpudMeVsoD6urowGv/f5jc50X7Cq6l/q/32l
	 LaEex/fwhwkV4NkRRWhAFje5CPbMSIMf6JfxsjEqCViT5OekyPtCTBcLqT+GvpBm5r
	 tfAK2QI5aafYHM2o5L6SpXfahmlP1xNbbxYqzSEpKxm2Lglf3xck9cgrEFNuy4wurj
	 e59MvfTwG/itA==
Message-ID: <45c9fbdb-0eb4-46c9-8004-bdd2f8d5cb96@kernel.org>
Date: Mon, 30 Nov 2026 14:31:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iov_iter: Fix direct I/O across compatible device pgmaps
To: Christoph Hellwig <hch@lst.de>
Cc: Naman Jain <namjain@linux.microsoft.com>, Jens Axboe <axboe@kernel.dk>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Oscar Salvador
 <osalvador@suse.de>, Logan Gunthorpe <logang@deltatee.com>,
 Leon Romanovsky <leon@kernel.org>, Keith Busch <kbusch@kernel.org>,
 linux-block@vger.kernel.org, linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261126053433.88531-1-namjain@linux.microsoft.com>
 <5cc60faa-002c-4c96-97e3-46d3002718c9@kernel.org>
 <20261130131657.GC29203@lst.de>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130131657.GC29203@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 38ACDA0012
X-Rspam-User:
X-Stat-Signature: zt3p8a4ybauoojk73mxhedzbxohee4y1
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796045472-371083
X-HE-Meta: U2FsdGVkX18+5WXeX9YXE0XtyZ7+hMqEZ8FKcNodwS6WRGnHmiWeIuJ2k3Ndqs0YIGdc0qcApcMsOpJHEkKXmxE0geIbxPobOh6P0OvFhj36Us3sU4Wwgr5lPCEZ1QQGEm3LjyVDFWDX5EEOVwuJhFwpqu8J8pkanyWTQPMZBp0eptwxVdS/IR6jNPYkWWz0RxnKy2ismgNI6MsKcWkxBZ8zjoBs3OVIkUxpBxcB+kne1SeD+GOg8M+vwJcb+J7TBR74NBJQP2HkgyO2xm3IRFWhJMfr5X/0xnpnNlt3xb4nh84VXT93OyrNy5OMn3XXc+35cnMB0yvMPf+Jx+J5IN9c1l7coxqK/WmJ8FYhd+5u3BFJlLy9rNQx7VmUBBbReyfiqwbJBHY+lj1Ts6JTWeE72ZEOPHYlcICvXaIJPEGQ0YbLsV+2AmE1RhNYFM7SHPPRPwQ4a3GxA8u0eH+p/w+6L2K0zDQiI0ntq1kEm+mDAmxIxsetUrx006EqGaoEgkrvr9CemEiY2ipJs+ncZy4b9xkaz4k9ITFZ3SqaHdQxWuKRFpq+ICFJG7C9gh3c6NGVFEk+vBuls/l+uGc0/yTwXA3KdlhdNiVU0JqLJRcZJEXuj1qpxaMBDVXauXW67kIqGpAAogidNubsnZOqrV/zKDM/AOI1hn1XwYyMyrBnAr4PUq1UX9mDUUScEhhF+8HpQkXTMIYDDjppo916sZ6mq706TS5wU3PC7ufJ3sjKLCYKgvqsfF4KnBUde87ouYA4k6PD+wIEwXYnl9DfFZBjltNH55LFe6MBRdGBjUcWx3mTzxHY1OBPK9znT22X9QAEIbevwIQYfo1Tc8ZOae2F0G0Iz+cPhlSzOlu7XPsMzoWXQDd2u6nqDJTkifL9cowyCi451laECYiqtPpyHM+C6MehG9at0WAkTZHI2opNmIjnXDALNztBXculVJuxsOt4CRZHJW3aOWS0m9t
 xzGm4opH
 wzyLs5qx6zdxRBf2LEkx70meNiDWLIZsLhyeL4oE4x+c2Un86ATtoY9+0QkhbU4euP7Tu/zVT9yRkDFIbYimacOhIQ9dtmOEfayjxwoWbzSQ3zlFap2+X2EwUhi81V4/A9aStgk01Y9f3jF5M3i8Fel/d/7EePkSt/CArU44SXNWudCyTtycvtw0hunqDPjIeksAD885BLAruShOK+06tz/3+3vbzfa/4cyND2Y9GIlU7zfkCEXXfEFTFofMmxVaEen1i5haiUUEvbjza1hwQUCfT2mURm9D7TZUPk40OVRtDGgWCnTqsd3PCGN5iNTuWpmHK300qxkbWwlqFo5ZMJJ5MtkLgz1a7cTDbdBMHurD/oabGKWPiPHVf55A0nw+CToH+Q88poabhLiTm/+WSygZn7T61vBmaQmRSlT7/lGuBcyEjsPuYzQF6CpKEq5QX3ccjelF9zLeVoRMSxNYdtBYYyxZY5RRwPM7jwUYmaxly/XInMqHcMgDE522QT2j3SXrHdqAONGe6xOWRAviR2wK+iR4mRlyYci0T
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 14:16, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 02:12:29PM +0100, David Hildenbrand (Arm) wrote:
>> Can you convert this to proper kernel doc while at it?
>>
>> Also this should all be working on folios instead of pages. But that will need a
>> zone_device_folios_have_same_pgmap() so we can defer it, not suitable for this fix.
> 
> I don't think the magic fake pages for ZONE_DEVICE mappings are folios
> by any reasonable interpretation.   

We discussed that in the past (and I even raised it in some shared LSF/MM
session), and I've been told that ZONE_DEVICE will always be folio based.

> In the long run the bio_vec needs
> to store physical addresses instead, but that's a lot of work, and
> so far no one has volunteered to actually do this.

Ack.

-- 
Cheers,

David

