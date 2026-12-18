Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDE7A606A68C
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngu2e6A7
Received: by kanga.kvack.org (Postfix)
	id DEDCB6B05C4; Fri, 18 Dec 2026 06:04:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC56B6B05C6; Fri, 18 Dec 2026 06:04:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDA596B05C7; Fri, 18 Dec 2026 06:04:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A2E6D6B05C4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:04:23 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 341E6A06DF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:04:23 +0000 (UTC)
X-FDA: 85556820006.15.5A9AA58
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 5FCEF100018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:04:21 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ngu2e6A7;
	spf=pass (imf14.hostedemail.com: domain of sumit.garg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sumit.garg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797591861;
	b=vfhOi4poH5NzF5LY+t4Tqa33RvkUg8ZRkzB1WLo9quod88SfE3IdF4QNipEXT5mRlCkGEk
	/JWbnb28YKjQ/YZk5maRcdVihsC9nzCuf8qh6d/Ako7BEtOFx7S7jwvWPoU+CgwNmn0/jA
	jlhvyHL+Qd6D6G55itn6pk1u7QqU8Lc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797591861;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/DQragIpps+Q1zyO2CVGZkhqDjE0zslRpKScakf13MA=;
	b=TlOt3aE6BUW9P5mafO8MNxe3zVnwW9pxi9RWPgcQCumEsUK/+hi/6+qLPC5xyC1YqqvzCZ
	YpjRiqU7gUbb4aLgNk4BaH3JrIDx3esenwzs9IYwMonqDLmrj59r7ScPj+JsuXAfbwAkqZ
	Lw0w7sPl2iX895pstonNcp+qMZpw2v0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ngu2e6A7;
	spf=pass (imf14.hostedemail.com: domain of sumit.garg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sumit.garg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9346458BA;
	Fri, 18 Dec 2026 11:04:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652621F000DE;
	Fri, 18 Dec 2026 11:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591860;
	bh=/DQragIpps+Q1zyO2CVGZkhqDjE0zslRpKScakf13MA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ngu2e6A7gVcG36c7qOzkDvd8kVPAyQbB5xBgNRavpuIynXNCaaBZduXwywk7H3RHv
	 F2IFuKCWonjcwIdJw5OQtfpoVn6aIjOMKEH9PyOb2/L2DqcbMORBgSU1InvBSF1Dzz
	 vGiYvVYK7oRbMGaYCsYPfNQvxf1sc6tKHmx7aXermX8RQ601m03bw4Lj4Mr6uM+oyn
	 boQmhmjNCLiMsoRevuyOHyYZ+fBYOzjKFn3OAlHzWUXmdPUu3k3k/bsYqZ2GkvYLbK
	 uPdh3ctAsxRQtp2hukG3h09HYC4vcKWEOxPBRRxKVuNglZgcJe2+LD2xYn5utlGUy3
	 cBOcGyprdl/sw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 9/9] optee: Unmap dynamic protected memory from
 direct map
From: Sumit Garg <sumit.garg@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
 akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
 sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
 thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210175209.224169-10-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-10-vdonnefort@google.com>
Date: Fri, 18 Dec 2026 16:33:54 +0530
Message-Id: <179759183488.13118.574574643652463018.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5131; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=Wd3rbetoButmABBbczElUUevotUIIHiqUTx2ZkFuX2Q=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVhVV+Vi12cziSkPxa3Uu4JnTCCekzr6rerv8wcUdHy
 cVnKt43O0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAi/bMYGT7c7g2of36VYZYP
 k3LS5faMeYbFR7VkvXdePhy6s+u1VibD/7JuE7E1nQz3rwl8sZq82DHPOSF4ad0xzgM9xY8/l9y
 fxQ8A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Stat-Signature: rf59spcfqscefmp5gxygh4nnd1heuufh
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5FCEF100018
X-Rspamd-Server: rspam01
X-HE-Tag: 1797591861-231591
X-HE-Meta: U2FsdGVkX19l1Xx4E1lnc10VMRrSTEZT/qycCecC20cLhbTriyhcL4la2vQWF9aMWdtAsZGEfyC9AjiJ/zRwwyMekqC7dXE0jwlli4ePg8tCKaJB+UGiwWoXsILGT7/ZNyHZTSPZFMoRa+HX6CV6KG1WTkZzzADbI66JXl7WK2WEb72mhXkeXFDxzM1jed9tMUON7jandD6xvYf9FOMqBq45EZHngA9X26sQlwlBgInLB1rd7ue3E8va1bd8l11sDHJBYoWj6aJPzrt2aUcRgRlPtO9cNalrfs4JRIQfCrzZsAkr6CzHLSF49sbau4RPnNmPMoDQt7DaE2Uy9stoQB5ljH+t19Mxk6i2OM8hsf1AAH800g9Wol5NiycnME6GFIOnvK39OS/88+s1JHRDQ1/RdwkpfGOt1qVbBLpxLResxSmCercZX7IUIQQdM2rctPHx81f2TP3lGeCpULLSXCKSdzl+BxbxikBVg22NmBaX+o+8/MKzY6NABV9UzYVwvOok1Sb4h1VjdZA5bJxp/sCtwlAhz+MZTKZrPYOP/Sfq/f91R4UKgIfZiBWIZ50pNV+nDzqpKhIO8NELcJEpcg5LC/Dbhi02im7Cc63J9z3saeQtG+8o58Q40/4C5zFFImq0OfnxF17kU1UOvt6pxNyGgxdfwlT8c7eAaCCq9efupoSIBeZd91rXNUFXMHWmuy3YqcIKW6NUK3WygqEZMXIsqivey5V3wWx9/tiCLvvX5TL+y806tMEJT2J9g8hrMPih64OzkB6F8dPS4oxKeI3dXDs9fhUTWjIGgzCeX5h5fQz3kXRGiycsD72yOvDs9F4dsY5ryHBqQY9kNjUR1LWKzLLYQEJbSw2C028VEIOKKYbPIuYj2uEa8nvRKzn7FHeK3YJW4xJ92wkBAkJQZ15Th9ZsRMyklIjSU++xSwZpjvffeIrbGm+o1wPEzGS71UVlZRQWHEkjftC/x2s
 +svTYXaf
 xtO9DnLOW8Kk+dw23nq9kNo/iY6o8EEr85l/p2J3bHslHFQtxMYv8Cj6Jq18PsVjP1XcOoa0yJA7Qb8gQnxB4Pq4lEtso+budoY5IpEBGMfCYAFAyL4BHltX49Heu0uawMxERX5weY8KTHtmuYXkrXYMKOpDpvbTEWT5fJYD6kk11cTNpCWvbEeLIdSq7jVoAJkkR5g2Oq6S8cimyFqgJWnNMz5HJj3oylVMV+7RP8fe9vokvd1sNdgGBNbQvz+dJKolQJY/EdCQnAWU3OwTH3RIq9o3UyrBy/5/WFaTvvPOK81wfiFPb6X6DX5mTfnpgUhF8ZBASH6ssCpZsHHDYqsarZqpwawSbah4b2rrm2d4LcNSEwfDN73AfciO18CLMT+pZXuA0eQRR4geIAPMQvxmKcaCYEjJxbJwxumi12hgW1PzPuBNn4+1p6vHMsmLv3bVLEqbXamF9xUbDceMUnNIaBaAHHI1cnUa8SH5iOx9C5Sn6x5CK5Vj053jnhGcB/f6yMJcY41RcNhYb6//zR79xcKlnbLjoZvAan36eF0ygzC+RdmThshVrKb3HMi00bb4nZQZH31I9v0Z23a87ebrEAIe6a9Cb8aPP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> When memory is lent to secure world, fatal CPU speculative reads can
> still occur while it retains a cacheable mapping. Use zap_direct_map()
> and restore_direct_map() to unmap pages before lending and restore them
> upon reclaim.
> 
> If the architecture cannot modify the direct map globally, a
> lendable-dma-pool reserved-memory node can be used to back those
> allocations.
> 
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
>
> diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
> index bf2c678108df..b6f698e25421 100644
> --- a/drivers/tee/optee/protmem.c
> +++ b/drivers/tee/optee/protmem.c
> @@ -6,6 +6,7 @@
>  
>  #include <linux/errno.h>
>  #include <linux/genalloc.h>
> +#include <linux/set_memory.h>
>  #include <linux/slab.h>
>  #include <linux/string.h>
>  #include <linux/tee_core.h>
> @@ -21,6 +22,7 @@ struct optee_protmem_dyn_pool {
>  	u_int mem_attr_count;
>  	refcount_t refcount;
>  	u32 use_case;
> +	bool unmapped;
>  	struct tee_shm *protmem;
>  	/* Protects when initializing and tearing down this struct */
>  	struct mutex mutex;
> @@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
>  	return container_of(pool, struct optee_protmem_dyn_pool, pool);
>  }
>  
> +static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	int ret;
> +
> +	ret = zap_direct_map(phys_to_page(rp->protmem->paddr),
> +			     rp->protmem->size >> PAGE_SHIFT);
> +	if (ret && ret != -ENODEV)
> +		return ret;
> +
> +	rp->unmapped = !ret;
> +
> +	return 0;
> +}
> +
> +static void restore_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	if (WARN_ON(!rp->protmem))
> +		return;
> +
> +	if (!rp->unmapped)
> +		return;
> +
> +	restore_direct_map(phys_to_page(rp->protmem->paddr),
> +			   rp->protmem->size >> PAGE_SHIFT);
> +	rp->unmapped = false;
> +}
> +
>  static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  {
>  	int rc;
> @@ -42,19 +71,15 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  		goto err_null_protmem;
>  	}
>  
> -	/*
> -	 * TODO unmap the memory range since the physical memory will
> -	 * become inaccesible after the lend_protmem() call.
> -	 *
> -	 * If the platform supports a hypervisor at EL2, it will unmap the
> -	 * intermediate physical memory for us and stop cache pre-fetch of
> -	 * the memory.
> -	 */
> +	rc = zap_direct_map_dyn_protmem(rp);
> +	if (rc)
> +		goto err_put_shm;
> +
>  	rc = rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
>  					  rp->mem_attrs,
>  					  rp->mem_attr_count, rp->use_case);
>  	if (rc)
> -		goto err_put_shm;
> +		goto err_restore_direct_map;
>  	rp->protmem->flags |= TEE_SHM_DYNAMIC;
>  
>  	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
> @@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool = NULL;
>  err_reclaim:
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {

+1 to Sashiko's comment here [1]. tee_shm_put() still returns these pages to CMA while they are
zapped from the direct map, and may still be owned by the secure world. The only safe option on
reclaim failure is to leak rp->protmem instead, something like:

  err_reclaim:
 -	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
 -		rp->unmapped = false;
 -		goto err_put_shm;
 -	}
 +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
 +		/* <warn here for secure world leak> */
 +		goto err_null_protmem;

Maybe just add a warning for the user about leak to the secure world.

BTW, freeing memory that is still lent to the secure world on reclaim failure is a pre-existing
issue since commit 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation"). So shouldn't
this leak handling be a separate fix eligible for backport, with this patch on top of it?

[1] https://lore.kernel.org/r/sashiko-outbox-264198@kernel.org

> +		rp->unmapped = false;
> +		goto err_put_shm;
> +	}
> +err_restore_direct_map:
> +	restore_direct_map_dyn_protmem(rp);
>  err_put_shm:
>  	tee_shm_put(rp->protmem);
>  err_null_protmem:
> @@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool = NULL;
>  
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
> +		restore_direct_map_dyn_protmem(rp);
> +	else
> +		rp->unmapped = false;

Ditto, rather:

 -	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
 -		restore_direct_map_dyn_protmem(rp);
 -	else
 -		rp->unmapped = false;
 +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
 +		/* <warn here for secure world leak> */
 +		rp->protmem = NULL;
 +		return;
 +	}
 +	restore_direct_map_dyn_protmem(rp);

Rest of the OP-TEE changes look good to me.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>

