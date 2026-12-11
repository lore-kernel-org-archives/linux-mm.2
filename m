Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30841606A680
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3rcn/wq
Received: by kanga.kvack.org (Postfix)
	id 53D1E6B05B0; Fri, 11 Dec 2026 12:59:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 514B26B05B1; Fri, 11 Dec 2026 12:59:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 452366B05B2; Fri, 11 Dec 2026 12:59:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 271466B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:59:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B170680883
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:59:36 +0000 (UTC)
X-FDA: 85532464752.21.7E27CB1
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	by imf13.hostedemail.com (Postfix) with ESMTP id D1A042000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:59:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="e3rcn/wq";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.47 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797011974;
	b=miqAfJoQ76xOP+MfskhW71EjhIwYlqdq0gOHoO3ral5N9kMGOOmIWOWzE8svAl78IMZXtP
	zizNd+rd5tREz/al5kCP8aaMvfgLaWHYwp7FDKP1WOnD9gnN6wzWz/0N3q5ukKww9ULCMW
	42rY0Jt/raLhc+W+KrMGgvqstOrMmDs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797011974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6JflwVxraqSwSNleSNG9MNirBPM9+NNhePMd2ISgaBo=;
	b=K9mw6f1GBw/mizqXl6ex0w3g+PtSLV85WWY1Zc//Uf8E6bMJVjfOFAnKRd3uttQNSWphI4
	EuZ8nd2/GRbTRv+oMlJknYUqwGII/efzoOJs3PfWwoOx6CQaxq8LcX/WUtqC/ApYADtZ0J
	1K9HCLKh187+Wu13hFVZiweGoP5WcqY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="e3rcn/wq";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.47 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1305974a12.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011973; x=1797616773; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6JflwVxraqSwSNleSNG9MNirBPM9+NNhePMd2ISgaBo=;
        b=e3rcn/wqPZ2MCMHWnxQLWwrecjfOngnaqEQK3nYx8yq70z+ui2YjQAS1bovejC2uSi
         P9J6QknLwMMh4DVmES3rOJ7pyzc06uVTQ5sxRvbzeOxefo6WH8ffyfxtLdF9VqDW0zn9
         5chHjYqdI88bGRzgIntfrkKkFC3yazLQw1noth8Un8NSMAchDQj/1WQVxM1/baW/JQ22
         aeNrVQ/9lihFBfLJ9Ft/qOWk3zRfT03gFqDFZyNYMkP2H17LGkJFAb2Ueue4P1Sno8q4
         5KyVFjsbviyhdCkPZap1FoGl4sDjBMfx45Hhz6SdQ7TaM4kybKJuzu+1B5foE5x+XcWK
         HeVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011973; x=1797616773;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6JflwVxraqSwSNleSNG9MNirBPM9+NNhePMd2ISgaBo=;
        b=BMJmX1kjFseadHA6RA4JyOynoiFQKXX8/3Yvh5P9cV1cI8qLk/MEPZmx2Oe5PmBHau
         FlD0hNqX0Lr64tEUOyQ8c/ufoAcXH8f3GtKaCvc/yEv+UTDE0RrFpRAQ0xUMAcrXKC3Z
         WzNr6LO4hpUQ44Kg8EbaCfdxMP52ADliDoVoQ5JOTz08SVGC1t/c0RytBvAe5O2X3Mst
         yy1FWvmL1lrsc9dQxWkrEZJKEAfYRPim4lLUPCJLS/4ax+reSDL5kxz1ArKQtbgU/iLu
         Zx0ugtmJNL+dHtS+pGUJtErIqRGZ+xixfGbxcbA/L/SjampGn5nLvlgeQczUaCmwud1+
         i1Jg==
X-Forwarded-Encrypted: i=1; AL+hErHqBZ/7+LtEybcitS/IJzCpSG6plmoz3G8oF4UUROHR6IOiLZP4u9oqKM0s/HzwkmEtvZw0tivVYw==@kvack.org
X-Gm-Message-State: AB4q+uEHMHNrID4JesYIw16qmKO3jWYoifDnG8ATExiLJL+0/VYStrKZ
	AByHdq2xfDHal81v/PjBKZPs6bXSd4vPUviQrwkoDTeZYk8TY6Pmzw6x
X-Gm-Gg: AZFdTZc1q2IkP2fZjFtaK/9t6uo6kj5RHZCIlgNx4cWCrTYk4oS5xZiAuEQywcKm9cP
	w7jMQU9rGM6X9NTgXZyvdKTMQp2Duhc6+WoWarBsJvh/oMYw1KkRlriWohVREMxA+xM6B5389gS
	/PtM4qMPum1UFiaOwUBlsHcXw3ZawBwg3kr1JbjMx68e6g23PI9oFqhSHYZSAWfUofCE+X+q0G8
	Bpyyx0GS4dgGL2MLYJPMUR1ptJbze3ZNFoKVyo2iLYTnTYsNL1yd829/A3zK6WxsRNMQ7V38mRd
	jk6bBfp9W+Eemfs4IgfyZmgOrK93hMFAc2HTvqDg/QQvnbi3fEwlILMjb1+yjkpOT9hFQO/2sYG
	TBOsAFKqBL2jf1knfM9fY4PFQAlSCtoCOkkmNrUwDi3knokvyCUfz05/EXR+N377riis9ryNoOU
	RnElRSXc+3oRu1ZCQjo50OOiTGVelSDYzdIRqwzQ6a2d+aQAOqZ1kXDiypQATDUfVF0f6SvvjiY
	SkG5P9PvCJ6jBiyy1K1y83EKhnFXFAFjwgyiuBxjCy0KDnS8WOaaCoS+Uf9Uif41S2xhA==
X-Received: by 2002:a05:6402:1f14:b0:6ba:c8f5:180d with SMTP id 4fb4d7f45d1cf-6c16bc11e70mr2506374a12.19.1797011973163;
        Fri, 11 Dec 2026 09:59:33 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c1609437dfsm889016a12.25.2026.12.11.09.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:59:32 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Fri, 11 Dec 2026 18:59:30 +0100
To: Ye Liu <ye.liu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
	Ye Liu <liuye@kylinos.cn>, Dev Jain <dev.jain@arm.com>
Subject: Re: [PATCH v2 0/8] mm/vmalloc: assorted cleanups and minor fixes
Message-ID: <axw6ArV6m9g7daME@milan>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D1A042000A
X-Stat-Signature: mgg1temcoxdwn83e1npq9kos7dgowuii
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797011974-616129
X-HE-Meta: U2FsdGVkX18XWHjMWqf9tDDd9A8yfoRD2LRaODAB+zdpgpC144GZamlFWCdYvtj980DNY6ltd4mTWoIrTpe6eje4xxxV4lAVcn/UXxor4IOql6Z/Pv+R6t0ei7AR4CJtBVdrOExQbDFuL8JpkmkEa1QkJ4gWF9z8cxIwZftrhTz3bKEmBoyy81Xx86j4hAunGYONcimedqMm4171UjaN17CswHxmYYSW6nMMbdtk1qq5SYUeiE/aZhCpemibXU3lxh3LScUbLW44qp3JUGASc5ndilI6gmIp9s2aByAq8YuhPPZltLSWla5+MLm3c7frGq0iFJX8bOCAAiK+aCNOuX3oWViK5eQHKFAUF8ydw5p77/oWCqr9EZ7dO9It0D80RCEo4LWXIkmdach7swmKsmOdOGABXttj+ux2F8iAk/l7ncz8VTPI5gSVcBMVWm8pCEJVOAm/91Fa+zVLkZHIr4VhyZyLgTfbxlXEGZc8avN44qXxHcNbB8hiZuaySL25vFu4oaRtQiM/PsX0m8lq6ty1iMTc9iRpHCdvN0jOeILSb72UsxGLZSAo7TgA2AHR4NeCyh+KEjmu7LZNCG8iC06YcIFJoX/pWdzAr4lagpLXZuujxzSi0FD7BMo2pTuR3Xb6FNL6PNkRJ9wW86bB9aq5tuYO8+L7LOsIm5PXnsBD2Lxkb2ANYOmG7WBzmcJYAiecgYvguHufnfPKDYlLbTkSLCr21hI/Nbv3tYxuOPNrqLkdA4FZMrEZvkBEV0MOEm7nirSbRV+Z7YjXqarjtWu9m5MhCLc3bsfgO/AWhogbBGGz4dX4CYgJW9gUKZaNkGYNTzGBH/iuKNSXJgttSropFyOnK4pEdISMNrlaHEx9+sfGmpRZQkIGq7gmYSwtuewWOIcnkJglGcMXk0ug3eyaJiUeX6gnfSvJIsOhUcc8mFx8bLODBK8A8XbP7dp4B4HB2beyrsZcFPu6bJ/
 NBxsCApX
 haJHxK5TMaBCRM7AuOCbUX8mcEZKPGNK+TB7PNqtec4meatZ824hqweWz7z25CsonaF/l7em385SwiflbyTl/9HMb2qxWVWu/KgsF4kUI3vpPVsHODyew5LpVSTp/h/nOQthdphipKCxtakB9OUI22M0RlDDIX6nt0iy1YSvZmzguEthoheKUwzoTuWHzX6E+q9JsmoP+H3t5V2jW8PFnI/lfza+lpSjuEvWSGL/5HIAVMiDxbZfutcFwKiouH33oZHkMeLXfzEKvaKpWo2t4A3loYinhyE+lXkbeUCNy02LguFJCml2NIJNvwHJ1ykU87TwnCb9mXFR2JDbSKRZc1w8FwhRJyNstTqkzjP1OrLyHy/8+VJ10mJsu0DmfO8qfjnqX2S+zzs3qUnjx8WbJHAHj9ABmK/Mp8cqbR0Pe7AOVyHdzc9M+CPNgEMaFTPmtm+iba1Hz/2DB5/MiFMyIonEe03Y+jSsXSiq2bGNklmYRMdkmNbD1ljqexD1+Ar27TCMeMAcayM9ATwWGYRP43qKii6dl7FFjOadQ6p9v5PgdDn34K5FjkhNpVcNWa2yfv3a6gc2vP9TB8bHtGibm2srHwm0j2wVqcIJHcoYlzJFH3k1VKpjhcracCTFmLpD0dgzEZ3wsey68SvIofL6UM6wbkv76tqb/67jjIQTNVDYwKXQsKnjF37xi7IVAJWJFsaaG9m53Po9xwH6OYp7kpBHy5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:26:40PM +0800, Ye Liu wrote:
> This series collects a set of small cleanups and minor fixes to
> mm/vmalloc.c, mostly around the vmap area pool management and the
> free-space initialization paths:
> 
>   1. use ALIGN_DOWN() instead of masking with ~(align - 1)
>   2. extract a pcpu_cleanup_vas() helper to avoid duplicated KASAN
>      release code
>   3. fix a misleading pr_warn() in alloc_vmap_area()
>   4. simplify the is_vn_id_valid() predicate
>   5. move the pool length update under pool_lock in decay_va_pool_node()
>   6. report the node count when vmap_init_nodes() falls back to a
>      single node
>   7. drop the double negation in vmap_insert_free_area()
>   8. compare addresses directly in vmap_init_free_space()
> 
> No functional changes intended.
> 
> Signed-off-by: Ye Liu <ye.liu@linux.dev>
> ---
> Changes in v2:
> - patch 1: apply ALIGN_DOWN() to addr_to_vb_idx() as well, per Dev Jain;
>   add Reviewed-by tags from Dev Jain and Uladzislau Rezki.
> - patch 2: move the loop into the helper and rename it to
>   pcpu_cleanup_vas(), per Uladzislau Rezki.
> - patch 3: use the "range: [%#lx, %#lx)" format, per Uladzislau Rezki.
> - Link to v1: https://lore.kernel.org/all/20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev/
> 
> ---
> Ye Liu (8):
>       mm/vmalloc: use ALIGN_DOWN for vmalloc end alignment
>       mm/vmalloc: extract pcpu_cleanup_vas helper
>       mm/vmalloc: fix misleading pr_warn in alloc_vmap_area
>       mm/vmalloc: simplify is_vn_id_valid predicate
>       mm/vmalloc: move pool length update under pool_lock in decay_va_pool_node()
>       mm/vmalloc: report node count when falling back to a single node
>       mm/vmalloc: drop the double negation in vmap_insert_free_area()
>       mm/vmalloc: compare addresses directly in vmap_init_free_space()
> 
>  mm/vmalloc.c | 100 +++++++++++++++++++++++++++++++----------------------------
>  1 file changed, 52 insertions(+), 48 deletions(-)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20261202-vmalloc_cleanup_1-b9fcdf978658
> 
> Best regards,
> -- 
> Ye Liu <ye.liu@linux.dev>
> 
This v2 looks good to me.

--
Uladzislau Rezki

