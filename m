Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B825606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5J67ymG
Received: by kanga.kvack.org (Postfix)
	id 4A9036B05B0; Sun, 29 Nov 2026 10:50:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 480F86B05B1; Sun, 29 Nov 2026 10:50:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3967E6B05B2; Sun, 29 Nov 2026 10:50:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1FE836B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:50:10 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B18F0A0869
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:50:09 +0000 (UTC)
X-FDA: 85488592938.08.0F3E648
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 21EB6A0006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:50:07 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m5J67ymG;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795967408;
	b=MqWa6DihOgRaidlkM834NFvqvYm3Me6SmPjyVCDaZmptOmdYR3hjXWhv1k2T5dUF2fZRmv
	L9XPsfhpUTMw15uamZkWW4kMDKQ22W+mD/5XcJoxaSV9gOtY7FDTV2ageyvpHBPWTc+4oJ
	ahJQGOltEETLKBYTLscK0obZVIs3Hr0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795967408;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xTeo6h7K3M88QbQhwInRsY9M4A2a3MyNAzsh+de1xZk=;
	b=InOYWfQx6rlG6xdw8f6jJEolPUoZU7GAiqkGmg3Ot9TYTaM68kpOOk3/U9BL9W5G6TZnMr
	lhIMM7ydFLaMBRqr2lYt6Zm2KgGlWP/bEiljKff5ZWouV9lWmbmXhuKT4lqcuTFmw5gY/R
	0CtZ2GCGkY/yjVAfpzMfDr/5NQyVkJg=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m5J67ymG;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 64FAF60E37;
	Sun, 29 Nov 2026 15:50:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310561F00896;
	Sun, 29 Nov 2026 15:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795967407;
	bh=xTeo6h7K3M88QbQhwInRsY9M4A2a3MyNAzsh+de1xZk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m5J67ymGsj3Lsg3YBKmstwBdPAYb/XkerZtKtw55U8wWusLmrgNKb59xxcdyXkWEq
	 7FVbQBzUOwmSfFCspXt6n13un0qA+2FmV9o25I0pf6kEI0RD6+7lc4GM5+Hg+NMOWn
	 WETO3wQS7i8pD5EkXkLYOh82N8iiGcrET0M+2BCYfoC9Qrd546gwjasB+l8inM3pkR
	 OeIcoIsnyCFkTnwUHGzD5PpTEAFK5H+vvFmwLc6pox5WyYIlLLRCBsVpDL/G1k5uZs
	 SVVkCQ2K0BVqmoTIUIpPbzLAObHX7XzQQPxOhK72fxW3ollZfEf4Ldj392qSdDUNPN
	 Lne/KrVCBGHpg==
Date: Sun, 29 Nov 2026 17:50:01 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] mm/secretmem: Keep locked memory accounting until
 inode eviction
Message-ID: <awxJqR8gJLj_y0h9@kernel.org>
References: <179586776810.146060.16432032400935006500.c113-v3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179586776810.146060.16432032400935006500.c113-v3@gmail.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 21EB6A0006
X-Rspam-User:
X-Stat-Signature: 1dgcb6s8wtasnj1xo5zppchgt8fq573z
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795967407-463321
X-HE-Meta: U2FsdGVkX1+X277cyOcbqhcNfEmO0ypthvznd2Bzn6SnQ8HmEg8JsU0gHAt8yBjBype4DHpCNvy7jiKNKf/fzvdocu50M4DOU1eQxJxqjSYYaNxGsIznCu60//fCWK9ux+9+7mMYAbCtynyQnjno6y0slNv+zgWLB0RrAPP1X7LUN+zzn7AkYJ0CYNnMGIOL89N2n+7YzhS6lSt3mUS/D7E17YNoZYYPomgw8z0Lsa8jO3RfJ6b3CCMQkSRoUUPHxzW3vk3jA96v3P870kcVqOKKYdK/3YBe+iL3jJykQpQzCcm/R+KVA86G95YOsE4xrpN4QycfHkujtIrZIRmRUnq4Zh7qw024WfUAGrdNfC36VVj9A572tuS26Td5BF+Yid138cvRDggpKzdl7WEKLLcvW49r0Y0swTRLdPAvO+Fp2Oyxdwm4F9hSMtsUi7YK7RJaRtt1kYR4TBxqVfYOoAHEIkJ2spbj/FMmhRGUQ7g7cXi5ymnYxmzGQKPbgznCm9ZZBfDNZi4YuilVmu2AX4GdztlZ3putqq64hpNe8Q4P7EmA/cQXzzX7BWzY1XqZwG6TE0rX0LRa8vNQ16Z+siqDrW+zntA8siKzr99w+KSG7EZGRmsvXA3HZ54SEHa8lqYi0xE2b79D+D2hXigQwpxYtCAGpZwQWvqMntopl3hB4voUEMO2nIBZHLYXTv/SgpLfM9SgdyHFHOERJMyXjOl2LBVH4iye/0WI7VOQ9DoN5kGN4Z45fEaAU/SkDWwb7hRXA2Tj2Bsj9A4tc6VXk1gUdihLAV3lNv3/qE74OfxJ+8F6Ng7gt/kBj4bHpla6dzTRdBGadInFGn2boa4RV3KxT819aERVF26d00RiKs++4JSRCMsX04Da+QxJEhmo8BJvEY40iTiJXmMnJUJyyBGUIMlPtNiv2TR1WUBu7Z1t3wxNu68VZYolZacVVjrerkY5xSuIho8+TgMCeYa
 Naj2DWor
 oozdXtPkka6Rc2LRqJVxU/ji8NXpGrK9HpnQ/UeXXe8AYSnrIS0pPCiG3zVizc5Vj0QlHcI43SnSQS1dpBJQoAc8VnGu7h4aQ7qSDdNz+ogbEQqu2777kITl/BCvyQM+anxHm6ULfIkAtkh6tireaN7S1RrwlgDeqYHYYSou5SHVL4Py3KkTN9LH4SSvtalMHXDHFE6SZokDNEYhxAAVYUmj3wSPQRxiujrhr/0ERs5T5a096CZSzeeBClV7utftizNEAzzQXLCTHDSUv3mEbMbKXgmwiMASjlHAO91vkGfrmmrEVwLpLNy48chrmXSXplHL0wttrVR23Fmpxx4cQvZpkYJi0U2+wJVpDunMQfUdiPj0Z/BrhWetwTjdQAEekhUACF5IUt265xyo1EguPLMtg8OyAVzlL/vmuMsNji1EehUg9pazYxaEL1UxvX/6wiROQ3f2mp4xs2Om+VJxCG8Xoi2RhCd45yX6X
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kim,

On Sat, Nov 28, 2026 at 09:09:28PM +0900, Baek Kyu, Kim wrote:
> A secretmem inode can outlive its original file. An O_PATH descriptor
> opened through /proc/self/fd keeps the inode and its unevictable folios
> alive after the mapping and original descriptor are closed. The file
> release path nevertheless drops the locked-memory charge, allowing the
> same user to reuse RLIMIT_MEMLOCK while those folios remain allocated.
 
...

>  	mapping_set_gfp_mask(inode->i_mapping, GFP_USER);
> @@ -309,14 +295,14 @@ static struct file *secretmem_file_create(unsigned long flags)
>  	inode->i_mode |= S_IFREG;
>  	inode->i_size = 0;
>  
> -	atomic_inc(&secretmem_users);
> -
>  	return file;
> -err_free_priv:
> -	secretmem_destroy_inode_priv(inode);
>  err_free_inode:
>  	iput(inode);
>  	return ERR_PTR(err);
> +err_free_state:
> +	free_uid(state->user);
> +	kfree(state);
> +	return ERR_PTR(err);

I was mistaken, and v1 with if (!state) in secretmem_evict_inode() looked
better.

The only thing that was missing there was a comment how we can reach
secretmem_evict_inode() with zero state.

-- 
Sincerely yours,
Mike.

