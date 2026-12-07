Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 326F5606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwN67WeL
Received: by kanga.kvack.org (Postfix)
	id 549F46B05B1; Mon,  7 Dec 2026 05:32:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FA5F6B05B2; Mon,  7 Dec 2026 05:32:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E9146B05B3; Mon,  7 Dec 2026 05:32:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0F8AC6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:32:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 71F491C43CD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:32:08 +0000 (UTC)
X-FDA: 85516821936.08.733CFCF
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8FD3918000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:32:06 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nwN67WeL;
	spf=pass (imf16.hostedemail.com: domain of urezki@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796639526;
	b=IYVh+4e3VYuPz1lNX62l+iFMBoaKimn8O2hXpg8Zsm79ZH7CUxkgl0qduD0Rw5q+bU9eEm
	CYUfZIBReC1YpYcLvkCuUQhAgLbtJ1XPjaUxT4UpBYdNA5s21EMggtEftKRsDmSuGWNP3y
	51fsxAuSWSjk4s2dt755AqGX+BjVGv8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796639526;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wrgjVItax1/AqbgdZNfIk025hLLs9yxpEKfQbwKaUQM=;
	b=R8UBTPGO7ItbwJwfQixX6dCrjW6IMX/+gOtGs4YzF+FHuYLaVmhxFuiDqTMe7ukG6MZwsa
	6Hcc8VcnRNSbj0M4LOKyu1YsbTDXmpE4YdLi1zseBNze9Sap3P8tQOVG153+VBLmnLeWnc
	IxkJooHLHJeu/lqnVScNHu2oz/kSis4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nwN67WeL;
	spf=pass (imf16.hostedemail.com: domain of urezki@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso270700e87.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 02:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639525; x=1797244325; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wrgjVItax1/AqbgdZNfIk025hLLs9yxpEKfQbwKaUQM=;
        b=nwN67WeL6hKgzOaozvgx0RbvuTVJWTyfDrzNQs8/USVQ9OXcF3jZKbWudDiDuNIB0k
         On9LINp/72rCbyt9N1f0n4BWyvLcB495U5DvSNnQjwGHTyyPAUrVsnWDtXlJ603Gyz/4
         Ho8BAFZ9QQ1/QjjxpdpbVXHFyRQIfNysOcJlQkDeWRgs547oYb2KJ7m58ZY701BUSFGU
         Cg//WHchMONEXwORRp/0MPCOHfyYGKeV+lucel68UYXbqUug0BGq8HZ/w5vmEsTerse4
         Itsupc/wVhIKUpk/wgUnAhATRed6uH3kbxMtSQ/qNC9JGsV42Pnpgt7+axSte1QDPdfx
         7cjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639525; x=1797244325;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wrgjVItax1/AqbgdZNfIk025hLLs9yxpEKfQbwKaUQM=;
        b=yV87HGYsyK7sZSl8EyyutB/JHr4Ffx04dK0WqPNLiDkkVXSngeraNxtsf+CxgB6zdr
         FzVyQh+TzxBCFGPThm3iv2MuWzNiKNXbct22+5P98qNNmVTbtM6U4+c+DnJABP0BYYld
         XpES2+hJ9gNr2Li0D3xlWrntAocY2ZegHufqrfKfyqxDxcIt6aLRZNURiYSm+3ScxZbu
         bBCFFponFhWbeJiZ/127WFl6/4I0AOz34seBzgRuBfRL5bKPSxp4stkt4me63pPOJPHk
         m2bxZ3wniyTxv2X3ycwViHt0BpBzTZy8eY4FoSKsxXAxEjiw4UPF6myX56RdSssXjIvo
         1HJw==
X-Forwarded-Encrypted: i=1; AL+hErFdlFoj9XOZuSWCiHa5AtlgtCNd6TW+KCakQzTxYcB6L1W0osY9WRfJ/b9tTi4vpUhrqRQnyCMwgw==@kvack.org
X-Gm-Message-State: AB4q+uH6JCmH1sj6fcfRIZ9K1+HZkgk7WqxnDT2aYSbjagb0IX/N1roD
	9iTydqZ17x2KG19wzJG6PjGXoUugEPVv+yX21t2RcRURjPxTgw/XZ+YY
X-Gm-Gg: AZFdTZdk6oICGJEpiELKTCTLk+jukz883s3KHtARIkuMCVHNEk+WVuPxuz8s0po5zN0
	MWeGygMWoV3ZvH7gRe65sk6sFqZC9VOFNxe6a37XobBTL3UtYSR0PBuHl5WkjAWny3rSKYSi0ZD
	DbPQ//AWBWUJoxzGyMz7JzdQQ7AzrxSye3CdX/SMHcK0Y9HB6FkSxi1IzlIQM/UU9pZedUNz/UR
	hUcL7uyPLC+HO5J/TttmBpGX3BOEFiUUIEI67pVvnpkbLf515B/w89aMBuHIIYVFMDALFIa/eF1
	2HIxsMXlx7KdZ3qmJyzcwwFL9iVykoEWcd2ZnwNPshI8ZFWI7W+GO9A3Ce8/Ym6SBSQXU7sn6fp
	pf3T9JvDqapq0+yWmA88mLL77ZLzQspYzXK32jkpSYsw8/S/pSV2Fk2vVby810blmfUTbWKWjjH
	SfwF7nEor96HHCrErSQ6DcbYNycUjCJR0AVwUYXRA71IWcD5e6o9hVJqQRw587oKXgvqbKYYMzQ
	IVU0+BHCwTrbl+i7HJ+yx9057WyBTNOic2LJbSUnBlILj/kotntZEQ48CphueAPsxG/
X-Received: by 2002:a05:6512:6082:b0:5c3:99ae:a5ad with SMTP id 2adb3069b0e04-5c399aea82amr849953e87.34.1796639524619;
        Mon, 07 Dec 2026 02:32:04 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384abccd4sm2800597e87.82.2026.12.07.02.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:32:04 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Mon, 7 Dec 2026 11:32:02 +0100
To: Ye Liu <ye.liu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
	Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 4/8] mm/vmalloc: simplify is_vn_id_valid predicate
Message-ID: <axaLItCOcC3PrsIu@milan>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
 <20261203-vmalloc_cleanup_1-v1-4-6ebde19040f4@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-4-6ebde19040f4@linux.dev>
X-Stat-Signature: f9nnba31sxsmwfm8851x7bdb3fazitt7
X-Rspam-User:
X-Rspamd-Queue-Id: 8FD3918000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796639526-268543
X-HE-Meta: U2FsdGVkX1/V/PIXaobMn9el2r8pvn+KKHohYXZjF+I6Q2/AFe78upmgFojoT26HDnsrkSgMkMHZ5UJUauZsEMIdrvMr97uhrdae61fbj7hM511n6qdy2MC+pPq+7ByNYvWkapy3y6VuwBu6ILdtuPHqPDd7fqaVYfqjQDXfbRaeiQqg6yF4xVz/QEJKyHm3NRCdcYHXmPrl0cQa6PNfEBpQKm9MkiLcOanstiqc3YgPrbIh3p2ncdTdwwCD1o3i3eWpBfIcNlX+73RA8gkDHc/i2U9QIlXki7wJRDCNFPEdxrlWxo/pLv+I1zZCMqobU2uhHrxtjzZGeYj4fevoZrPk0kg8m9ivdnb2Les0DeyDcF9qw9lh0jWEhadjViN+p1qN3q4xoDseoES0PY1nhzA2X+vANdF2JnHWKRmaSbW61p58kQkRzDV06K3mCIjhDwV3GKYT52WMe81u+kXkN1gv6SATXmPSVWz7BIQtqOWAIPAlrHqDBWXVyQuaeKXFDQfdDObBzCgeT29IgP6gjgoGByDNmQeaxWw1PGUrjXVB5Z9AMlmnBf7tPssVPOO9eM3daSMU+Remq4mQyuH8HPoDexGTSokxxO0E6EW6yexCem44LQrcTrVcdjDm/5XReFamk5/Ndoxf5QxyPwnGDvxoLKnT2pKXIj4jAuY+tswEHbnpqB/AQpmzs7b65fnqSg49jp2Yn7FLW1jwkY7BU2Tx1gS/RR0WmLo5bM4Ji6DsGXCEgkpK/xfN5tNG6cMSPD5hfp8/+MjNDiXy5HDQmmq8pXJU9M9dM60Yob7R9eNFNi6B+bPmI0U/Jyi5v3Rb3B6bGGE8y5gHk5z6adgUSkoCscCIg1ZvwsJDU/s8u3fkRmr7UEJqxMi8yWnWmMueDH76aAn5JYrwZk06YANGWvFXj/+9uqEUTcMBEVahz6KxA4x/VvifVgg2DHsB/FxPOPkP3/Nrsxm6alCiMnA
 D+35r/rr
 +9Pg9yplmNzBBh1FaDS/n5tdr5gF+Jd/UdHk6VQCydH1Q5L0yJLTzEwD8+w5U7pTmNkFAMwOUoCnI1LFfephVJR9zSNLW9WRcMKs2SaByMVR0ktiAgk43L+J+H1vt3tsRvTHike3PZtcoDUb93RKnoWViCdwkAiH7K9ua2nFV1RQm/AxhxkmSQXyxGHYSGxGaLaXn1DFVSrVvdmtFzHepowaSCAxiGpVzjZw4gUeyMRcQr2ccLzIEjIFdfTBAP7g0xaIEt4dLaYUFIHF3RdPCp4eVgl1n0h/vGYVzKqYMSdFovO3vtjEZu3Lf/F9AKY6bAaqfOL1JgojMgg9jBS16IUXjSzYk25sjDrMicoxX6kDBOTiWK4cR0JtGAONOe+q0m6/wvNwDPpoMQLhyUBYNmgp2jcI5sgbEzTtWpnaSi6qXoi4oLadOrV8sIAzfNyv+nmKQgkCt6v0zJGxX7Nh03jtug6slvARsVYDeBZiCgyRNwKnpi1F2FEtcvkbZT4JTIiY+u64fszIBC9YgfLqvh+eBfUcUDokZTIK8QB9GJTVWy3EoruPUMYuFlhhCUz5oghmP5O4VgoYvKaZwyZk72gPRcok1NcA3MoyTvwrQoMP2BhASm83FllIzUMIM9F+mCCzRZOLLeChKQUElYe8rlD1WP/PIzaLR7Zt33t1Gi93SOgY9TxW8J6T9H+ILckaCIIMN9tCsjm5oPwIiLMl2jF4OcfE5e3wbHz4X+tVLK67JLI6/zUsUaHpdK0KcvF1Z9EAK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:22:15AM +0800, Ye Liu wrote:
> From: Ye Liu <liuye@kylinos.cn>
> 
> Collapse the if/return pattern into a direct boolean expression.
> No functional change.
> 
> Signed-off-by: Ye Liu <liuye@kylinos.cn>
> ---
>  mm/vmalloc.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index ed4c4f7054c3..d076ef22b84a 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -1100,10 +1100,7 @@ decode_vn_id(unsigned int val)
>  static bool
>  is_vn_id_valid(unsigned int node_id)
>  {
> -	if (node_id < nr_vmap_nodes)
> -		return true;
> -
> -	return false;
> +	return node_id < nr_vmap_nodes;
>  }
>  
>  static __always_inline unsigned long
> 
> -- 
> 2.25.1
> 
LGTM:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

--
Uladzislau Rezki

