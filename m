Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28214606A689
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnK0e3N4
Received: by kanga.kvack.org (Postfix)
	id 4B86F6B05D6; Wed,  2 Dec 2026 03:47:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4699A6B05DF; Wed,  2 Dec 2026 03:47:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 358356B0619; Wed,  2 Dec 2026 03:47:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0BAE76B05D6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:47:25 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9E11BA55A8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:47:24 +0000 (UTC)
X-FDA: 85498414008.29.9B1F664
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id B0F1940007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:47:22 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cnK0e3N4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201243;
	b=S7u4nc4gvHJKArd4yCVZFdyZq4y0fcbZ0ira7jno7yScIyjOIj14u0ksWz17r+4tZHiT8D
	7IJ8kVS0fPU9gm64GIGQ/jluweRnAuGsTmqWmO34r3DTaLap5mR7UqWwUbayIVqlkyfw+H
	Wr9Iv4sAvCc3SGmaU8EFrYOc6HECFYk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201243;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6jb0RUTzoeBEMemu63YGe9tfHzxkDKQY5dkcB8gXnVM=;
	b=yQEX4AA8pgg6IpW5mMDt6Yjyh9gTqMsITiQ3iYnSId7qyZm0x1FaJz+D5WC/QmG9jfd+Bx
	QWSHQOkfXWe4WiGL3XsMzj9F2dWk5rBRx78+h0HEdBp2T2WehnBkMW73ZNcGg8bHs+KdxI
	5WYyY8zXhrUwdd0kt7bNn0tklPfbmvk=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cnK0e3N4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F269407C4;
	Wed,  2 Dec 2026 08:47:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFC841F00924;
	Wed,  2 Dec 2026 08:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201241;
	bh=6jb0RUTzoeBEMemu63YGe9tfHzxkDKQY5dkcB8gXnVM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cnK0e3N4ILzUnzpw3cgU2S++Hqw7BRNVQZXVNYG6tvdzcD5itDw5Tt3iY710PpwyB
	 A4fpexIQg/uwFyR5UsTDweq0r7JYYD+LMUt7IDmmxer286ZxcneP77waYd0cbsL+ag
	 VhxfQQ7x/TYQSfoxU/0oiojyJ067IEHkWCy0yj13xQu8j4JRi/X4RUGVV7SQQasPwF
	 WmQvrcA5jyWn4pe26l0wdaQ/N19/4RLGZEyKa/5CMIx3yILM8DsSAT8kXAzDj+4JFk
	 9p+HBZwsq24mgvETabAzSD2FLxojR+rlOL8WO3SVZNSu+F5ui415iqDpwusEvWp/V5
	 U/fmNqClRacBQ==
Message-ID: <03aa8009-48d2-4e4b-b01e-a5f4ec15eb7b@kernel.org>
Date: Wed, 2 Dec 2026 09:47:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: don't allocate the replacement folio with the
 folio locked
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261201221305.93395-1-azpijr@gmail.com>
 <ecc37588-8324-4640-a094-e45dfd59633d@linux.alibaba.com>
 <aa390202-1978-44b0-b744-b6bdaf106366@kernel.org>
 <1a850e32-9242-45e6-ab46-bd23beeacc5c@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <1a850e32-9242-45e6-ab46-bd23beeacc5c@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: B0F1940007
X-Stat-Signature: 6wpbya3mtjagnhnhz1z5qhz3gxdfgt11
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796201242-160903
X-HE-Meta: U2FsdGVkX1/NsPx+OozAe4KeuXElh8WjGbz+5T/oWtTtvLnmWN8w31XP0If2pDC45khK7IGO2joLmELWCb1suAKl9qYr8uzcLvlx7b/ZeUwLJUKLv1DqudE3VTTZlO5H+6KZS5aHpA9vEKRP/05ynCIB/Yb12idwvLBJCW1IPq53ocTuG4kaQoU9dH4p38LM6XiSxu6UmRjKa7Mtwd3o796WEpuS5Vvr3eI38RNSBFmexSJjDjjf8tG6/ERd37lyo+JSewORzDUx4532g9uW9GSaffnTaU/GufLkEjYJ5oNE01fGhVkqugHLSdY1uCt3s9S9bXKk0i2deheM2F0D/XkSis9FKjBFkUVIpWBdAnlYLRqUerPyJIkBToBCJYOwxgw8TdFBH0vFKFKvVDI5rTCCgNgURCRyKetzoj1XP/oqxMwVTXcHOisVDhCqyoW2duQf9g/Bf51RNzoGoZTI943fvcIqMRMb4QF20q7oEf2Bv55zalx7eR6sKSisBICvNX919MGyh83cRVYH1C+vr8ybRATwiziZJk/fBpxQDvbiHH6ULXpbyVd9N5/r5WMK7UWlvAqjh0vj/lZ+Se6xkxkImR6yY53NZge3gWK9q0K5OiSjqq+0jzRHXYyLJDlK4cag/ZZ6xugrKWMbYNcRm3NyjIR0KRfZb6es+/jjHuWYwZbGihrjfVfxztc9iMFMJwHvHGPUPT/wE7s+cEgXQ/fkyuhV9pKqCRuh52mKf7v/B4oi9uhPFcpfxtwwSxnb7NT1GtPHDn5boKGAuCumGoSxi4lqpHlruOwCvFeJqEp53i7jPOh+VM+p3KIDVpRE2fP1ZOgs9iKqOkMim5yLiCirm0H2q4PeTypwbzpQYdx2BlO5tmq6nRguewabXdVwHoympftP0eJyE1MJjaTYxe8BdUZKZ9OwGz8JGP9otYcNgL16/BM3W9tZozgH4MUv7fJUckFkkA1EoBCPmwU
 TKXFgZF+
 Y8tcASTFTIg/WrieODeMxo6G2gj2lS3lSrxsSIhZF3rBJuPo5zSMlS0CNM01Bqb+6SGzkYmGghCgDfjq5JmRa52SCyiPm1v8fkXkSQKZ53KajMhZFiiM/IqeMsdG7NVcBYfotcXMwVACRGQhjE/lBMBZdioa27cti0xaZAivGcR2OKQ85PbgjCOXgoJOS9qen6Kj/inIbirxJ4Eulc7hmY0+9l0fwNwNMntBo+7aw/ujQPoxT8UU+ywbPksoUNx71mS7JjUBJpL+8AIrIHYT9ASqxDYx8m1TFMPRdTvPfLvkkhUNGGWWB2Chbu0zHPvmOCUzXem9ybGJsPSTY5TZj/CJgNSlAHFj3h6Hj+7/S1Itug5jRAS/VCHBi58hZcSrvN+SbVQtAD306joaFDhSenIiTOYBPmq4YGaOxu1JBS2px7mocC/86k07Lxn2vrL0IAbe+Jnc1Dzn9w0uwUihMG+g3cbekGo0N7Ywp5K4zxkv76iF0Jz1ddj3C9NW6vk+Ws4y6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 09:14, Baolin Wang wrote:
> 
> 
> On 12/2/26 4:05 PM, David Hildenbrand (Arm) wrote:
>> On 12/2/26 08:45, Baolin Wang wrote:
>>>
>>>
>>>
>>> Why not just drop the __GFP_FS flag in shmem_replace_folio(), like the
>>> fixes in your previous patchset?
>>
>> I think we should try to avoid allocating under folio lock wherever we easily
>> can. It just screams for bugs :)
> 
> OK. But I still feel uncomfortable about skipping the swap entry check. 

Yes, that should absolutely be handled correctly.

-- 
Cheers,

David

