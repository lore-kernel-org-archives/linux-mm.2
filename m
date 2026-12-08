Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83578606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBG2ugyF
Received: by kanga.kvack.org (Postfix)
	id 7703A6B00EF; Tue,  8 Dec 2026 07:33:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 720746B05B0; Tue,  8 Dec 2026 07:33:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60F1E6B05B5; Tue,  8 Dec 2026 07:33:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EE8866B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:33:16 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 980211C4727
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:33:14 +0000 (UTC)
X-FDA: 85520755908.20.51849C3
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	by imf27.hostedemail.com (Postfix) with ESMTP id BAE3C40005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:33:12 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SBG2ugyF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.177 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796733192;
	b=5wJ8Bi0UxF/OQ7/wRrWf3R+uZJUgD+GRPMM0zPCrr+93w6oTv67El0QSH6GNndGTcwRE2o
	FEPvbOmFzdsCaZ2cxz6bccDBPUDj/FK0vxLXFiOxVVQPB+H9PrHNyHNqzKlbfARnkg2iSu
	MVoGDEg9HBWE2BU2h6s8mvr47j+Ojoc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796733192;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RCYCUCbhScBU+KffmILv8Jy9fp1Vt6gELXRpIyme1G0=;
	b=VuZ6rddDuJ2QhnfwefR/NOLA6LyLwwgdo/BFgZ3o3+3tOV9WlyVl7W7EhgS7sEU3+Q9RQk
	RZNw4x5UZypCRRIOtBPH6LiaourIjRKU7bNegboXVcNf3aeL+YoFPST3P9Bp70wfmEBDYp
	KMCy75iV2RlH5l3Fl2VjqUYn343sfYo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SBG2ugyF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.177 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so38340341fa.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 04:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733191; x=1797337991; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCYCUCbhScBU+KffmILv8Jy9fp1Vt6gELXRpIyme1G0=;
        b=SBG2ugyFII8OWuwN8KkhWq3J37vtbDyrK45t6JXxuSME6RGNpw+NWo85vSkn2XNXqc
         QVY9T4+JsOUeMZY6z79h1Mq4vcHSHm3tJsbzLtmhNk1t7uzlguyeuovulHwDJN7i5v5v
         J8mPtC0061pLHPSpMc+4u0sTb2KE5gpgGN3IBxrsbyR8iTFpTkEA5y/9i0ChCOM9SbB5
         jaPubFLfeKc/+dk5LtyA78WoPr2Uld0cf5/tTBztKwOwxKddk/w9kq0fnCzjNRTR4auR
         92GtBvcDh68o4tY2Qp6x4iGvlWbhyK/+1gnFCIavqZfrlrQj1eRABY0kQnI1XSbTZOxt
         an0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733191; x=1797337991;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCYCUCbhScBU+KffmILv8Jy9fp1Vt6gELXRpIyme1G0=;
        b=bB2lHjqNupziLnWnSiEqrQA5/w9nNgs39U+/I9ifh2/qPBf9LPG3iPRpeQA4MQuS/G
         ws9bx9escVdv123ebMhSg/mnsB5X4hLnDyYOZuHjox3P3ILJZb6s2revfEAmaPz+dgyw
         POdUVn6kDrbbYgM1nOmmREiA1SpZ26SC1+oN3xADwQVowiz0glFcfWgE+OMWhGd5sWjD
         zqHum4p3hxPAkgAFgwBhTlaUnBAPvx596OQ3KtZeG/OjbG2a5YH2Qe+JZWf6WfseE4D0
         sOGvsj7lcY0ip2aNPiqKahywfMfW2laGNAT590gVyEjFULiCfsDXwz/pzx1i/yH4x6vZ
         KXFg==
X-Forwarded-Encrypted: i=1; AL+hErEEtCI19FKEMxagzGnabBH/Ang6f9rnObHhNq3NgDxbTFtPwMEY8HzYn191KWT8QOR8BQi0PKL73g==@kvack.org
X-Gm-Message-State: AB4q+uECcx2+++PHzYAST+Sq3QKdO7XiaPlFFNm1/0zHH43PhCBdBENE
	VN1PVlTGBSWmGf/KISGL39F+YonBR58bMboS4g1WtEC+dehNWlY5jbBO
X-Gm-Gg: AZFdTZeXiLY/xUhLBhzhqODXDFjnRjmmWyczFk2IFqtQj3te6xU538Dsu6nzVcoV2iM
	GuZJwt3uqzkieK1R/OjcLBA6DJVdkAwRA0+RakaIve0JQt6Zov9fpyliwtswO/rRnJHi+adK7hq
	UDl8//cwU1mRZhwpN1aIsNhEPapeFKZ2Pv/pUq759hkEEemj7CbZVHboA5mo1F71ERywWyem5pE
	NB2zlodh1BULMiJFqOdMvG2McWuwAqoEU8W0NRE00Rt8cHK29r7lREnwBPk1kv2MJ7vChwRy32f
	ZxmCsdHpSyh9LVI9L2OgsYm5dFmDz6R1Ia6/y8QCbAGaEN2/cEBcbbnLF34nlRKFGKBdPdj3F2T
	k6fMP83OiVNYOZ4HWOGXsSbWVr0t7HpEQATSAT3SGIQH/Ivq/hveF6T4HQEtnS87aTTV1Xxm+eJ
	TMXSeDakDqTlldhJfG5NwSw+ttuVGToM6GF9t2Q+jFnBAgk93OXMBb9T/I4Qa98+LqdvAvaO9WY
	9UZApVBxNF4hQ6cfM5wD9drvjA5bnrq/367alre3y9N6f0br8X269Crk/6J/P2uQb35
X-Received: by 2002:a2e:b88a:0:b0:3b0:277b:5628 with SMTP id 38308e7fff4ca-3b0277b5f25mr14941361fa.25.1796733190709;
        Tue, 08 Dec 2026 04:33:10 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b004d14a61sm39402631fa.8.2026.12.08.04.33.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:33:10 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Tue, 8 Dec 2026 13:33:08 +0100
To: Ye Liu <ye.liu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
	Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 5/8] mm/vmalloc: move pool length update under pool_lock
 in decay_va_pool_node()
Message-ID: <axf5BGr_z7avPWoF@milan>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
 <20261203-vmalloc_cleanup_1-v1-5-6ebde19040f4@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-5-6ebde19040f4@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BAE3C40005
X-Stat-Signature: au5eftbds7rgip63cd48kwrw9snnntr7
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796733192-68511
X-HE-Meta: U2FsdGVkX1/KNUWPKtMRMuIe1zLHQLQiT/WtEL2mohEZ6aTbMEzogE2iqmz7sSGvHt1z/fD6mGtr/XbmdGCX4d0NTiso9tzv1E4DBLWhWb/ZI0DSTEoo0xyWqZb8c4O0SyRjyCKXy3I4i8WbkeeS/MMI0gLIJ8SjI9Fp2O3N3o219IcOtkHhVi16E4O2ha4EG4+kGeYpsGZR2emXRuCJDGZCemBkwo3C3BQSW9Mj4Yw+2wGkIzSuefRnyN3JLTiWgu5kllVERTbPvq82UbIyOclgRg/r9IRSmpZJl98rz6hR1tx/wD4fobsWUIB32Isz0JDEDACgu5pt5Gs7Ou3aEWFERDqSXhi9LcSPn50TMdOl1VycPRBLZHsvFWUwMOakXa4eiaCCGLVIq0jIjoqQZ570BWiIQ7V0aCUBkiJmemdy8A8R5RV38w3B/RLELTzj1N0JNYCxj7T610DdBXNrHCX/BDMjeUP+Hbxu2EzjGnvG4bFearZEuto1TcRKbobSln4po7dEP4JOKIZLtPZ+/jRi9/EBKYVZliUQUgEFaaSlCrzEH0hHMPKb520OdHKARq9lydxUpuXE5jeGknjrLXQ+jTIaVoSc/HajoJ3+uFLiAb2yN8EurNdMzD5muEsuk9MbD85BzlNonma62/4U87H3Y+i9No3c5REUhGnnXLPk/td4vh+SgpE5uwvb+5tKBbRiLL0m60K0zw3pC8mL3pzhUh0DN32SzPLwhQaNzzP5Zx+qII2i1tQU2dKjrSGKk97HwH3+1CIPfhhBEMM2xSDmOPvfr/YmNH7ZHKtxjiAH+LUn6uJdD1dX7WxIwK/yeNwUpFa7oIDxw7OWvx7XvwFYM0hQTVYk5+x/tnGLlPmLJIchqxBemxojqLYvGJscbYoqxi/PqOsV5nNkpp4GWx/tIl0hmj+WZFzkWVMdDzhIsB6e3oJsfd+/q5wFappS/kkOt3t/QUbsYeO3lL4
 px2ADD2q
 3cwzEO8L23Si10EGaoBMRpK2T/3BJf4bnSSdmnE9Dr/DXoq3g08BHr1RdPwFiNyMyT57LqbZs3dOLN8kQpKK4D4+FiPxlyE9jC4U8xDll8mJ5bA+glh75Ye3Ls5kKiM/CS3n06sxvTyPCU16P2/rcsHrhpsvpYrgQONPBl2tFRIR5J7F/r/9flJsdCrAEMcWQstZgUAEs19GbK/2bMkIbhbBPkoIZsA0e/ro16O+ozkrCeUh0Als4QeSmMLpYWcEc9ygb7g/s2clxZcBAAfV3zyDW3Tc3Bar6JDyQ2Jm1QqgOnfGLusRTfexxlKlFHDq6/O6gHFyTbsYGwNaTkLGbpPB1S7oTiQ0xitQ/A241VV7/6Sl+aYael9PvHWB+Bm2sc5+k+47QL10+cB/NAkOFV1EWjiTFN3W+Al6KzHBIZ4IVusMgDIbGkQj/lUm7nkG1ZAAqPOXp9HgfXr02rioIVwaNlsyPfIJDNDyIZ2ArogxEVcwmsjIkSWABZxYfa4FDBCcCUKsLJKdZrfYlNSACV3JKKH5OiCYUQEhsGRDlMwMl/R8KUZs87/rQBIPF0LhIp/zXNQ8aAo0KpL6/+uz1D+xKWzIEQWEAE2W5qkZAWv5Kn+A+P8eH/Lg8KuAof+GqCqRtcxUy1WYKZG3xLlWUjMDGfaZ903zr4e5JsGM31wI6sQsj1ssS7i4yaTizkTwK0XNMPpTfgQi2cQo3rOdkYs53cyeSrvGhVy0obrjknV5fu0ExocY00tJwAnCkWXSBJMwPHY2uFQ4BmuD6Kbq0PClLYQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:22:16AM +0800, Ye Liu wrote:
> From: Ye Liu <liuye@kylinos.cn>
> 
> vmap_pool->len is protected by pool_lock, as done in node_pool_add_va()
> and node_pool_del_va().  decay_va_pool_node() reads and clears len
> outside of the lock, which can leave it inconsistent with the pool list
> under concurrent access.  Move both into the same critical section that
> detaches the pool list.
> 
> Signed-off-by: Ye Liu <liuye@kylinos.cn>
> ---
>  mm/vmalloc.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index d076ef22b84a..e24d04d2f4a0 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -2296,10 +2296,9 @@ decay_va_pool_node(struct vmap_node *vn, bool full_decay)
>  		/* Detach the pool, so no-one can access it. */
>  		spin_lock(&vn->pool_lock);
>  		list_replace_init(&vn->pool[i].head, &tmp_list);
> -		spin_unlock(&vn->pool_lock);
> -
>  		pool_len = n_decay = vn->pool[i].len;
>  		WRITE_ONCE(vn->pool[i].len, 0);
> +		spin_unlock(&vn->pool_lock);
>  
>  		/* Decay a pool by ~25% out of left objects. */
>  		if (!full_decay)
> 
> -- 
> 2.25.1
> 
LGTM:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

--
Uladzislau Rezki

