Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A051F606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIAlUqfx
Received: by kanga.kvack.org (Postfix)
	id C9AC56B05B9; Mon, 30 Nov 2026 06:13:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C72146B05BA; Mon, 30 Nov 2026 06:13:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B87DC6B05BB; Mon, 30 Nov 2026 06:13:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9A53E6B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:13:37 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DDD3A120A2F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:13:36 +0000 (UTC)
X-FDA: 85491524832.14.D3DAE8B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2AB4320006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:13:35 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WIAlUqfx;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796037215;
	b=UpDQnZKAXhQFkyqVUTw7Jm7jF+R+54qVst4OTw+ks3aXcWb1ag1AxoWpqVkmpyz1iKPq5y
	QkLc6U1gPr9+gd3cRzMB9zeV8b7f7y7DcuUiaR2pbWRvpmTmzHuzCtTSYySjrX1Y5N9skR
	+o3oj62DFx7LDHCthTJzRxnzJwghgFA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796037215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SnI64FfAIEzsW/gAmhs/TGQTKPMrJ1PnQmqGTSLksAE=;
	b=TYhT1Ywc/v43nLOxl5a5gUxUDac5JiciO+x/WGVomzlMFO2Yq6x2SlxAqezZ5u9UgChnTN
	mkAaU+/Vl3+BDtW5gmb9MifvNpPVm4j2p9xAb+uVsNCWFgrKYDjR7KOOvHaWSuTITvHEvH
	3w5OT6yU3Vrvp87ruesM6j/bczkBchk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WIAlUqfx;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE53C61811;
	Mon, 30 Nov 2026 11:13:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7FBD1F00899;
	Mon, 30 Nov 2026 11:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037213;
	bh=SnI64FfAIEzsW/gAmhs/TGQTKPMrJ1PnQmqGTSLksAE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WIAlUqfxbZOf8lXxGiPK7sCCwr1jL0/6uIP2w4RgASwV1yiR5BM1n/r77/o3VKV/S
	 MQTYPpV6LMXSYZPbiqDaA5dZfs4apt/y5Ltj6He3KHxCwQzMrcQfoiiTY3JgXU2FWd
	 hxVczfku2TbV4lTjikWu55f2ou6J1xeA2DAnAvtai3HMQ8QI3GQOZSaRC2e2m0CU9O
	 BDs6WBwrUncr1JhTtxeSDy9NERvopZWCZsBmwXrv1EIX/miIQNwpwhDsXWNecov133
	 DSkHPRS3LQjueHVKEMH+7MMZNFcPJvM5FudXXHIK4jOlT1DjwyGHVNV0MRXmeDcws1
	 YFPnkp49CiLUQ==
Message-ID: <61e206e6-45a6-4fd9-83bf-cb19f28ebc51@kernel.org>
Date: Mon, 30 Nov 2026 12:13:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tmpfs: escape the space in the mpol mount option
To: Andrew Morton <akpm@linux-foundation.org>,
 Yifan Feng <evanfengff@gmail.com>
Cc: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261128233747.60722-1-evanfengff@gmail.com>
 <20261128181319.fefb285a551d3e477a38237f@linux-foundation.org>
 <20261130020905.79031-1-evanfengff@gmail.com>
 <20261129181245.b72c78f8e75252dbe582dbbe@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129181245.b72c78f8e75252dbe582dbbe@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 2AB4320006
X-Stat-Signature: xhbbuf3q41eqmcs3k4w49b9amrsrum87
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796037215-873360
X-HE-Meta: U2FsdGVkX18hlUewQLhlbpXhELDN5JNQHZHVFoosjTYVJWUWDfbHHZHgx9MEi/pI+sqWSZgv7+eTiDRMQ0r8ISgzTwwH6RrrjlEjAe4nYa8irfXm4xM8EW/kjD9VRJt8VkwOezcDyxm1p47oKMv8HaqasPTPrA+SXSybZIwYp+hWW63asZKfFaHGjB7ryeiK4FrsUJmUE1zJky2WLNGm11VK84kqMVU/R872yH4TsMp/7+ZMRoWjYGJl1ANY91ufKl27laa3ZmGx5/bo0CZGbpDJkNx83G9ba4+mscXheySYaiVl7mWwv0mHVQku9R0MjDw3BFC0iDWG2C3Z3l5bEMMR5AsWdHPUxv/w8YrMwQ+U6uE6/Nqlz+fW3qaMJdMp6ztdax2ARXu683ubBKlt6KJOMftsn/UjsonZGWQ/ti67B85G4U2oWuhJNG7goqrjMtQw2tJFI71XVsMRvGBrtFXfwzgzcPrBjaJpFbPj32YdiB0mNDhDwv0NMcN0ElPpRRN7dTWaChx6Kh5CVyksn1eQdWO1pq0tjC5M2Wt1i5i4pNaf3ES6J/nr7i6i/FImrYuzy/HD6glUGfmGG/c/KOR/nm+y4R2sAc7r+1tU85oMS3Fj2wngO42wWUaDffnUbWLlIZNCltqos8NH0MlJoAe9td6ze+gZUNSRMtALXSnN8d9CAJWQcQL90qy0RfGeOFZ2l2DtlrA8F86YXlVgKk06I0DkgyUrIWMHFfUUEZaEVuVqpbbdH19eFPkYCKJaYIDFDdZxOpNjlz6cWfpRzizZzFRvJHDFcF2r65EFoDUzdRymE5rF5OCcsNch91rZ1/hNdtAI6UoO/wj58rBA/C1The3EtdrDC6/q7ltMsnfBksBEJRtdLajEWLaKDWbuNAOyOUQTWNsOhNEbW8TvLmbKminjAsivkZj0bj+Y1WlkYUbZnIPlnfpMWNDclrqTM6yMj/akcN70PytUKP0
 Y7u7fLqx
 Zp5Nhi5uk6FPSnapbARmOVUVLrgL2Yrg0stqTOdW+nnrrfR4WjxFt/ihIz5XLldBIJ6w4YBdMx2dpCRdawmiuYxbClmGqp2k3c5/RRvvrEoCqBvYU87JJmoCBlzRK4Z9+KEEoo0R3q2CHc+xNUf9lyPdnIgYFZYgHOqCKcy7ywGxt3iphTF6as98l5+1Q3lwiTQcK/gm02wpgK7RCK5c0LCYXmH87/xkS5h172Opd/omvSF6eslnp12v/Ytrj6IsCG1iMCBoqRlQD8uCrRYcPbYNhP44r7WzHawaymUcJo8ggElE/o1kDorDL0p+vMIfrKArBI2Z67Ki95N1cWASZ9GlTBEYg8ilN6rgT66imE3aQHAO18tfBQQRki9J/8wEwWq0Rc+PfzvuLCBjIsdWN27BRHPXdhAe7LOrSgXTKx+oF2lleAOJ5lzIzpTxe6zCirmBKSXYpEEt+lyB4ER31oZ33p7BJZVe2QA5aetgaiVaEjreBb3unp+s73gPHcDAjsszM4ziq4GucriUjWp/MbNgcpEGL+ii44sbpiXXZeMCX1y0V2N8mXQ171Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 03:12, Andrew Morton wrote:
> On Sun, 29 Nov 2026 18:09:05 -0800 Yifan Feng <evanfengff@gmail.com> wrote:
> 
>> On Sat, 28 Nov 2026 18:13:19 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:
>>
>>>
>>> what's in /proc mounts at this point?
>>
>>   none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0
>>
>> That is seven fields where six are expected. findmnt and getmntent()
>> stop at the space, so the options they return end in "mpol=prefer".
>>
>>> and what does /proc/mounts look like after making this change?
>>
>> After the mount:
>>
>>   none /mnt tmpfs rw,relatime,inode64,mpol=prefer\040(many):0-1 0 0
>>
>> After the remount with size=128M:
>>
>>   none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=prefer\040(many):0-1 0 0
>>
>> findmnt and getmntent() decode the \040, and the options they return
>> end in "mpol=prefer (many):0-1".
> 
> Great, thanks.
> 
>> I can send a v2 with these lines in the changelog if you prefer.
> 
> If you could please.  I expect David will be processing this patch.

Yes please.

-- 
Cheers,

David

