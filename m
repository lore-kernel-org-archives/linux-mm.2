Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 184F6606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/N1U49N
Received: by kanga.kvack.org (Postfix)
	id 1338D6B05B2; Thu,  3 Dec 2026 04:16:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E4096B05B3; Thu,  3 Dec 2026 04:16:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3B166B05B4; Thu,  3 Dec 2026 04:16:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D60296B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:16:19 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5B08E1605F2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:16:19 +0000 (UTC)
X-FDA: 85502115678.27.63EAAD3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id BF85480007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:16:17 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/N1U49N";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796289377;
	b=vZPpM/T1TBFSpq8qS4y3wPBPwpQ7+Glx5fFoCZj+czEG3vquOOkUMRGTvHNEp2UXNZxwbr
	swUsiApRgzDMPbqyO/EIekEv9p0n10+7/ZmOQuyzbOQjlN6o+SX0HKY4cJM1yVxkOKfUOV
	eIG1ZaR5172HXyvYeixygUSxRx4WFsY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796289377;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iM3oTWKWy+G+bidteOKAjc8bZQuOqGA3YmNfms9nD4c=;
	b=3hlVhw9FfU9Zy/JWUrpXzdfdv9YYLSYQeolb5eJToTh5kqNsrO43Nx3XUqRPiuXa38e6iT
	er6bBMI37j6uH/lXs4VkteS+sXFGcDz4aHHooB761RnupHbIV3RgBbe+uonYyRRORvOcz6
	3DgiG7LOHKqROkHju5fHCbS7QnwjZu0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/N1U49N";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F104043A89;
	Thu,  3 Dec 2026 09:16:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D578A1F000C1;
	Thu,  3 Dec 2026 09:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796289376;
	bh=iM3oTWKWy+G+bidteOKAjc8bZQuOqGA3YmNfms9nD4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z/N1U49NpmM2JpLyeRIBUXnRQJ2vJTsUVfF3MyYliI20vBfV1XRrJ6PoJRl8icF3a
	 Sh1CtuJADIh3qD6BXMjaD9DOpi30b5oMtxVA3gtLvaua7CaPomNk/kIyfwaxmpa2EG
	 iPcPgS3RC9ZHpZRZlnSWXPxuvmSX1qLz7MRW2TgnRw/8sv7fVHWpw2TqUAVcZyHvfc
	 9UHI7nfhfavyE60d/3THqKYcJmThhYZsGkc/7UY1xuwRTIekZ80+XgXV4zeI31f6fA
	 7GW+pZS/rT2g/M29Ji0U1zKnkJg8pOYtwxVpe4ZEXNuGrk8LilWHC4bCjq/OyR0V8M
	 qRfWLARJK9tww==
Date: Thu, 3 Dec 2026 09:16:10 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Dominik Maier <dmnk@google.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R . Howlett" <liam@infradead.org>, 
	linux-fsdevel@vger.kernel.org, linux-unionfs@vger.kernel.org, linux-mm@kvack.org, 
	dmnk+artist@google.com
Subject: Re: [PATCH] backing-file: enforce write seals and writable mapping
 in mmap
Message-ID: <axEy7hfKP7glNo9X@gremlin>
References: <20261203020416.3569911-1-dmnk@google.com>
 <e983d54f-bb4e-44ad-8aff-eb2c350082a6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e983d54f-bb4e-44ad-8aff-eb2c350082a6@kernel.org>
X-Stat-Signature: 4qddtztti5xa7dj4hitzskdbae6xeck3
X-Rspamd-Queue-Id: BF85480007
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796289377-644897
X-HE-Meta: U2FsdGVkX1+owi+t3oOoIzzkc6teigkSDgVebhXJSFKnP2vGBcNaUU88jmxWr0YlmO/oTXWgvOzmUx1ApFOp5dzPd2MnfjwmAXj5wmNYQ9xp5k0Fo3uodyD72uAv2QXhyA1GTg3Rt+t3T2+IQTvKr0ukR4QKtp3xC1qavcqb1Ec9TdNVUggF+TeZDNOYUXNMjFFdPnZU+Z4SlJmI2FnAI4XEhUshW+uUuhuwjM9pi7m0u6hPYkGPD2SAAt8U/t6D82KxXZMcAuOYHThlrXsfTSkYsGcVuKHfgX3u7cfIC/JItElr1RG70zVNJ5XVZOrIRnNmbFFdfAXCD4bm6EN46mGsKsp1nMNVOrXInYos4sruaVNHjf3UB+jzUnsHxBLWF24BkL6wP2Pf7vmC4zXickepIHHQjN5csALB6cHEtPMViAW4oNPhlYGZbgIjepnglwI4mFgoSVRSI+Epf+CGSNESCCxztHFcPtUqOLpPpcejNuBOASXH64Qn5miRzWtYTm9HYhhhsT6uOKpi2Kqp+jHiVfWp2h2FlYIZzGoH0ro0GnWfho1fW91Q8P6ybfwZj+JgPOM9j1QN78MLO+JjWL0z2H7PR9DWuX0hkb8YrrU9RrFvSfnSyjRplVXIrx7aCOho+eV/7wHKHqKca3BRlJVh0Z6O5Wpp8SW132+TcX4sjtC/uGAhaMUoB+N5EWdblBkSca9JzG3AjyL2vJp6QUXC/a7mNobuPvwThtHlGlotxUNgknQUKFAqH33fnXYFPTxhm01Pvkz6NKrvEhwip4/+etf0biKux/J35X6/7cEA89Aa7ddcRcA3Uo0b1jEzaBjIAQ1mY/uOqasAYNnLvYW5vYYr4Uybfq1eTRuiuOFCGgtxHO4fmPZZdg+pzmf5olNF2VBtCzyiEnWdvswF4/o0gl4UE99Px6pxpzZWxUcKox+JCfNtxj0BqvO/FLxcUlc7mSwaQqyMvZNQWJ7
 T6yzsCRr
 qvInYVpZCWYpKs1qOkOqa5yyVahc/Gkw1KOl+LvkN3b+vI9OPF9Xm9YgodWN8Yb4vigNcH9EaCIYeSJSaIYmW5yR52Isn/ptRtVtp1oU9u8xkBIugPcSlCyRlwUI0gL23aR7mIt71E2U09AlGZ7geyEVFLPp16aBC6EL55Kudzmh6yS2VTWh1EXmTZZBtKadaYZ4tF3vaVd82BZ1k3raTybXJvDH4uZdGqn2TAnWrrhvlMHiUP6BS4Ux/zJ4W5VedcKjJAtMY7AB2M1PXK39cxr0TUBze255EL5zEqGOBEvU8Eh8Zz2ZHoUudlIYC1230h4I+lpo0gSF733gfM5z7X/E7CpsQww4X2GS04ymgb8J9u7L0+YkP+pyxgpyz2SG3TyFY37LT6RdLNg16+KW1+EWxuNPtCyvBVLlqZ/Dqn2aEKm+gL/AklgOeYk2IRYElznyJXf1UStVrn+6iUM/6vSZVtZs9Su1rCe/NLrlTAa6f7V9YK/d81IgRI7CEibVPgtf2/6wFBjhSIWS4LJ7L5wEVGyAfmcpV4+CKJhA5DWpiM7f1grVQl5Rbw9mv8+qNdd+7mkd7kJW6Kx06lLC0UGY4/dh9A//0EbEhaimBRYE+LE0Q45JO/etQyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:33:34AM +0100, David Hildenbrand (Arm) wrote:
> On 12/3/26 03:04, Dominik Maier wrote:
> > do_mmap() and mmap_region() check memfd write seals, FMODE_WRITE, and
> > mapping_map_writable() on the outer file before calling ->mmap(). When
> > backing_file_mmap() switches vma->vm_file onto a backing file,
>
> Ehm, what?
>
> Lorenzo am I daydreaming or is that completely shaky?

Yeah sorry Dominik, this is making changes to core incorrectly, mixing and
matching a bunch of things.

The problem does seem genuine and local claude confirms that, but it needs a
significant rework.

Given workload the simplest thing is for me to take this over and address all
that, I will obviously give you proper Reported-by/Closes credit.

Thanks for reporting it!

--
Cheers, Lorenzo

