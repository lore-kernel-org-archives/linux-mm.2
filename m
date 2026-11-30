Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2A71606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ny+0pXNo
Received: by kanga.kvack.org (Postfix)
	id BD2E76B05B0; Mon, 30 Nov 2026 05:19:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BAAE36B05B1; Mon, 30 Nov 2026 05:19:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE7056B05B2; Mon, 30 Nov 2026 05:19:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4FB256B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:19:58 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E1F61A80EA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:19:57 +0000 (UTC)
X-FDA: 85491389634.15.A2E6447
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5525C40009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:19:56 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ny+0pXNo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796033996;
	b=UPqkloalWoxAsPJ4tjrBvXFaFqWdiLtfZqujpzlOhAumhH2Vc/kDOV9+NkkpKh2TnULC/5
	FKZ/pjOr5zGNMSgyhNBF8J16mFJSI6fUDat1vW3A/ZUtnmvThVpwl+nRR4QNcPU8XNTQBK
	N+VpP0FaC4+3xDQWZEEH7k6ET/BamtI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796033996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VbVrZlKO5JboiLsxfGLGvMWT8kUBS7K0/Jn4ILCanOs=;
	b=VSFCF2I3ygWwZI50Z2X9zccp+xYcnNCfX1KulHv4rBRDRxx8R9xqvwPrR5kit43VeGjq00
	fA/ICZqRb127bwmVoGvmN0NAwRHrOgwBafgbzHkQUPA2uGTzsFezfXkzlovz22CB0/wlGz
	VPRvcqgTA4IncAjGarUQacb6QuW7E6U=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ny+0pXNo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of osalvador@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=osalvador@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB15E61EA9;
	Mon, 30 Nov 2026 10:19:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5731F00898;
	Mon, 30 Nov 2026 10:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796033995;
	bh=VbVrZlKO5JboiLsxfGLGvMWT8kUBS7K0/Jn4ILCanOs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ny+0pXNo1Pc5qQwWNjX+Wn/EgKkxVb2CmxefOTU054dPXEYUe/MCL7Vcyqn9+dwip
	 p8Px8LbRCGZhSdRnkZ+ckyxRgBLhz36gfoveYXM3QDzYx5RN2pxFRo/g9M/aVaaahu
	 e7oY0Yw4daXiiVulxS/BfGl0AqUMZOW0r7SMpVLJ7tjFfvQLeLPq3jpIDu1G4nrqHO
	 qsZDIYIQSvCa5+aR99scQbCHA80MSxB0E3dk5cKXA6HB6uL5Fi1JQFYgiyjUgMl1Ne
	 6LsB10BHpsVwMqvPPqq5DC5PbxQmAdnZy9D9t3LoHE5eC+li2C8vq2AYaK/9sXtZmM
	 AVEnx4xPPMsOw==
Date: Mon, 30 Nov 2026 11:19:50 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zhengchuan Liang <zcliangcn@gmail.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Davidlohr Bueso <davidlohr@hp.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/hugetlb: stop hashing address_space pointers for
 fault mutexes
Message-ID: <aw1NxmIse7AeZofC@localhost.localdomain>
References: <9a97a64f7e7aabc668499c426a2417a77d13a2f4.1795587203.git.zcliangcn@gmail.com>
 <650e5497-1625-4e05-afc4-9db9472262ae@kernel.org>
 <3a5c3796-8ab5-4516-bb3a-e1c3993d5b8a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3a5c3796-8ab5-4516-bb3a-e1c3993d5b8a@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 5525C40009
X-Stat-Signature: ts9qwqdi7meerhxx3koqyghiqgzx5tmc
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796033996-96194
X-HE-Meta: U2FsdGVkX1/ItifNc9fIMi69Awlz37yl+XNCxYCbz7m+b/GM/RqCebMRYormZ2nmzTwsPpb3RNhV9f/MMq24WOthePmsircIQi7jT4qv9HmugZ7YOR/G3bsjPwkf9PKQUZBOBfsBtbW4UnSwFjmEk9Gqjr+5N9pa5nac8LjkSAA73BYi6izQ5pdC8vHliw4tUTxv5pniAvrWd6pW6u98vZPopJJm0/i5w+ArPMr5fLHTOr4ri7SWgaNRUOpB178Gw4dT9Yqg/GCpJC3gSig4Dx+kQk51PzepK2bERlv1L3WnRHHeqlm8u1NKeWGAapiDHi/i3h5Anuf3NKmCazT6SClLpAZyEaU4Jt3zyM/xfhe9k6ou8pQAjcbzPVpkPz79mVA8HsdyyRNAiMJRcdOHp3yFzBSthrFL7L3kV+l6ZFoSVjhbf6CB6yw8zlTv+dUXwgCAWwtV0X61GI/yPUPUOp6ckxb7XqG4ZXhfJsFHVD0G7YcNzzEaB6K8pppVtr/2gLaLe2wNDqZQ8n726+kLB3KoaXwGLsUiNazaWYM7i+dGRd6CZXXSmXRcfA5eqHqOgKWqKifbnpr8hcWs2Pae8SwFtnjzoFTd3O31hgzJpANGAmGjEanIu8p+irNUFzd8dxH3GEX4s7vVj1oHBNXXMfTJ75bcGncN55ldgqSk6Jvyf4rMBJvu6yxBdkJVqdmI69hN+4RJdx1onIHuLgEzHbCclANxa2OBbQYaVuQoUqGF1LyaTKYWpDHufeFp5Op4u0gb/Tpz5S+v7lKVZ0upMcGlWLSEvN0DoeZ5P6R/LCHd7/t9tn889L+UhAzS8L5Sl+VrCebmHkFpf2sz6gi2PGIRmLFNThObZuoqSYcslJoU6oPJsYvrhLQN8vVy2fa6fly+qaUPSNSRPpUgpW47plAy78C4DLyGcNjB/PsFF/lgVcJdItymqPL2CpDbyi1v1hUiNg8b/GrnN3HLeeF
 EDr95Lc4
 uR8f7WQGS16lHdtBhrL3dWLEzsjPSYJTU4h4HQC1MGY98LhCvZAmhTS+6717ej+D6nPARISNgqo/Bo7dHUA/I3OOs2Bmee4Qao3py0Gca4HNwIny7yheHD2wnN3N5VFp5YzCU1QnZT1e9VmEIhfACEZnl7s0zFZe0x0aUzKMVVQyb8r56SX+QyIVGMgz86ouJxw/ScV2fcoq/7K0f0RqihD+txjZqbRVxV3v8tfdKKXUC/JoWwi6CnDvo3L0FDiE/AczIsSZZ0bsvtYR35Q4Cq/frE93HOMftWzCGl67EFEB0Up8jaJI4lNiHylqQMx9tkUbwfwZutRLILnCOpyeNQD60pAiIuptALG/x8N5dbxzoVRRYc7L4WD9KaKhHSHKuRRYhOn5533QImomAmtHP3ZNhz2Pg2ZEDdPIfVJGKmWVVDSAeimrN4N6ZbbDgodrC2XkQh/rN0y2T0XBvogaM6CDqwvd6iayy4hq9CU7dugqkfc9KeUpnjPMYJbCfryYu4YkA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:35:06AM +0100, David Hildenbrand (Arm) wrote:
> On 11/26/26 12:20, David Hildenbrand (Arm) wrote:
> > On 11/25/26 07:15, Zhengchuan Liang wrote:
> >> --- a/mm/hugetlb.c
> >> +++ b/mm/hugetlb.c
> >> @@ -6091,13 +6091,8 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
> >>  #ifdef CONFIG_SMP
> >>  u32 hugetlb_fault_mutex_hash(struct address_space *mapping, pgoff_t idx)
> >>  {
> >> -	unsigned long key[2];
> >> -	u32 hash;
> >> -
> >> -	key[0] = (unsigned long) mapping;
> >> -	key[1] = idx;
> >> -
> >> -	hash = jhash2((u32 *)&key, sizeof(key)/(sizeof(u32)), 0);
> >> +	u32 seed = HUGETLBFS_I(mapping->host)->fault_mutex_hash_seed;
> >> +	u32 hash = jhash2((u32 *)&idx, sizeof(idx) / sizeof(u32), seed);
> > 
> > Both can be const.
> 
> Can you fix that up and add my
> 
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> ... and add some more details about what we leak and how you reproduced that?
> 
> ... and then resend? Maybe that makes it easier to get hugetlb maintainer's
> attention :)

Sorry, lots of hugetlb fixes lately

Current version with the const fixups LGTM, I will add my ack later.
Just wanted to ask about the suggestion of using the inode number. Does not that
provide enough randomness?



-- 
Oscar Salvador
SUSE Labs

