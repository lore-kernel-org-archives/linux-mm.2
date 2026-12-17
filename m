Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03F1C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHdDKss+
Received: by kanga.kvack.org (Postfix)
	id CEFE16B05C3; Thu, 17 Dec 2026 12:19:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C77196B05C5; Thu, 17 Dec 2026 12:19:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B17206B05C7; Thu, 17 Dec 2026 12:19:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 848756B05C3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:19:00 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 221BC40387
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:19:00 +0000 (UTC)
X-FDA: 85554135240.24.D431B46
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0E273180003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:18:57 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uHdDKss+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797527938;
	b=fPe3rulSpROsIwW8b1Pwc6x8TZWxSZB+HH38MGVd7uTUV1PnW8Cx2ORVLMxyZRHRYrUlzv
	WpY2j9CoRVSl0TiWIT6CfUsV8ECmvRnrGry8gs4xFjWV0n80zUYpVHC97QuzKzmEjU8ruA
	dfU5RNDEJEd1ijahD8S7ttuHSQWrN8Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527938;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7W7FsXLLJqtOpdFU6Y4S09CAsGPoFI+YFLqCmsiGEa4=;
	b=XN5rmh6LnDv/V1mu+WI8sIDWMW9W9y3aMkm5+AkQXlvcLp6X0NQZeYllreASl9eNNaI7Pp
	GoZlZmIT11cpVdef7QyRg6GJAeJLOe00NAHKrqm/iuQlfO0zYEs6IGoXZFXc9RH9ZocRWd
	pVNuWoYZwk0fWPxk6FBkBxFyk8nAPdM=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uHdDKss+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so468180b3a.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:18:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527937; cv=none;
        d=google.com; s=arc-20260327;
        b=AGjjR5OBfPWBtdePAZOfB59bobCrJKFIS5tOVEPRfsDrgrGXxmlgC0W6EC+QzS8swJ
         Miyek13qRT6CSQme8Ibs1Z8hf7tdYme1VgZTiuP2Qh75hQszR/m8CJIHGIwHenCknc9B
         Jq7JAPcUM4yA0bScyIyxWmogo9pMvKtZ1EH46X1mNDZGnRiKidxJ8gWBSKThSEFewi6T
         1Ptx7U1+059GhgrxG+lculteIE9qdeVzkY73IAiRmoZEJ10xImTQ/rVvXL/9BvmEJ4A6
         TEztZOV3cjwWobG53dc4XzXYnCOVjgvgHS1z5qnrv2ckdUpHbvMyj0TTxhs8GAljWY62
         PKHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7W7FsXLLJqtOpdFU6Y4S09CAsGPoFI+YFLqCmsiGEa4=;
        fh=95bwtphnnVkoKECKH14/IomPaAcT5lW/TU6WU50AavE=;
        b=K6yJMAUGpmuWW6FuXVZ701VTmyVXXuaQBbm2Qu2sh2tdvBIm5uZkjM9LmjQUYI22RO
         Dht+3KfCllZD2fcsn65LkfogCP/kvAHJ8W2D+Eg//FsZsyxrVwDoZXPDzHl9lDRrqIEt
         FdYdkzCDM81QhyRP89aco7xPZmWXJD68jIhGUIim13hFUwT+RAfCNzZAUpLsvzl2cXYx
         Gvh1Ln0e74yTsVABsVWY7eJxmDPkSjgrmWxsIFYp3CkQtcHj0Ffq9udi35Bjmj7Y7Z7R
         4bHBo2y08pI4h7DZ3Q5aA7SIJYSMHGZXHnrURaKGbOHn1W0aMrPoD65sDgFL7AjE3N8I
         fHxw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527937; x=1798132737; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7W7FsXLLJqtOpdFU6Y4S09CAsGPoFI+YFLqCmsiGEa4=;
        b=uHdDKss+c/TANYjESmv933l2/ornbJ3R83RKbgSIWhBlmITJ5PkkTARJiW3q7q78TO
         je5vZRrKw1447xB54cP7+GgG8uKzRcVGAvTCwn2MelRD6+wWNN4+v7J1bYUhOh/Uz4ne
         dzzn1hQAXT2vWvioLCifbrpbv5kbPGcqCxivisOtwE/AjvopQXDZfBDAawQhaCwkPPv6
         JkSvrbf3EAYbFLwBaB09ZFrBsadSaBKtE+Hng7zcF+NO133+sh5RYR6ryuyyUpiiz0ql
         EsndzEXPh8ErJ++V/iFjgaGOY+gwRuvuUWl/GSGkE1sewZCvIhoexxnn0eka2H1O+qux
         IvNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527937; x=1798132737;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7W7FsXLLJqtOpdFU6Y4S09CAsGPoFI+YFLqCmsiGEa4=;
        b=u7DCL8W6TsxHNyAq4FUHoNQmtRAlr/OQHRnIEPdCl1kYmouQMsfRgwCWmE6Mu2J1M7
         BncCCJD5+nHG52PUUBYovyUI3MpUNU3s6Qk3CyWhkY5m6QbXKJMlAAVzt5sTB6wpo+mA
         7LBHXO/IiPyq5xE6x2XB7PgIfeNxHz56K4ulUeb0f8bfrGtyjvv/qSl7aD+IdpJLwvjb
         ovQuY2YpVBAaB5+exxKkSess7z0tT9jk+GeNZJX7gJ/Mpe2grSIswYTYGfA7Cd5Z7xev
         Ur/fs9HG36N/5kLK19OLkNhuVLfQZDUljWkxRvGXCQjLlCmG5AnMNO06VWZfraQpW+/8
         OEtg==
X-Forwarded-Encrypted: i=1; AL+hErEFIFrMTFSSW/4FE9hPzvTKgkTTCBUz5MayChUWP9Vc4LGPweeduYPgmXa7Etsm4QOXPGDjKYqrTQ==@kvack.org
X-Gm-Message-State: AB4q+uEEAIOXHBxqXmJmOXC11gGmYAw0fGXFCVRZ2scZROrn0R2fhCZ0
	tZMcW+a/Gk4hHXOQWmZwBTLusYsd7xsUgm+feynDUNFiwLpIy+bZ5+OHi+UfukTA6NVAmwl/E32
	HdIEu4Yo3HBxnGOpInEfayPp9oXB/DZs=
X-Gm-Gg: AZFdTZecyg8yjeNfp4FGem6BWl23pgmGDGx1vPPjB8zZhxGd0KsGgUdSzZfEAIvsbuP
	wJ4mB3/6eD74tGgfaRcl8+IZg/lFqachAMH/tNqVQe6YC4YVSG5ZfcbKAD2s1XFaYO4ZJAejXxd
	Q6C7q1KTH7xXQhMNmKMPklFir5omdm7zIJsIYWEeulnL/TDrd5MQ1XzpCCBT7xDuKNNZ+SVJZN7
	fT6p68ilvn9SAXW7dHowz03wl9JCMLnw1WB9K9i2RnXky76zIdibvX8oSWV9oN4gih/X2s86wFx
	YzQPxqBjS8Z/5OkoFEypZ11mDJa5MAc2MrNcwDYVMBLv041zTPVppaWxd6FREk8j/UbFf6pxlWK
	tqiWDGV90nYW+4Is1U08zClXSj0YNQ/wbAL7EVm29j8z36pp4sm013o2TWc3serEtZd/dYHLDq8
	NrBsaGQW2Mx5gDsw==
X-Received: by 2002:a05:6a00:1794:b0:8dd:a9c:d3ad with SMTP id
 d2e1a72fcca58-8f210617718mr2054728b3a.22.1797527936797; Thu, 17 Dec 2026
 09:18:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com> <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
In-Reply-To: <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 18 Dec 2026 01:18:19 +0800
X-Gm-Features: Aa3M54pJM5KpwHsEi4oDKadS_uy9sKrceA78WBN23q6_UUDr8Ikw1I2jVVVEAj8
Message-ID: <CAMgjq7Cmgh9W6YQ_2vfAaKAcyxS6CwBf1snju7+Fug420Pz9kA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm/swap: make swap table allocation more reliable
 for defrag_mode
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: i1qmkq5ctj5aod7tmugu3td33xocyodt
X-Rspamd-Queue-Id: 0E273180003
X-HE-Tag: 1797527937-572968
X-HE-Meta: U2FsdGVkX18S6D/EI3+V5+AYkFt9C3rdPV3SSmaRlj1uM1geUaxsGUFb0pzwolnJW+p1qjUWswEtVpy7vJtjiqRHwmQvAn4MsX7gaZnd99K/d6iN3ZRtKCk7QahZnn7VvPFP/+5mFDD3QldQ23VY2F2PLEA8wwVeV7Blz157PY1u2WUQ/T88M0KP2GGe4gZANr346Stq0XV+Cl7pgRCcwp+6PB6up2zWNacQ0vH4GAP+KifBbrXrpMmAkpUtlL0ZmgX+swYvPzHXy7NVID10/j56qsV7xQIv+86INBlElP175bDuAjb6URiNnHybY6U79H4CUVvuV0R59m7md2xjUqn1vUJ+UoB028W+mNIRvcArebepDwco2v1pKUxxzVTN47W6oMqdxRQnJtkyer45ke6qopMoeG9TxfFXNATmSHg474k2bZXkdxOnuf4T+nLzkNl6TigFzTHjz9GCBfFfw5csxO6D1gKNStNaClJU8NPXUuotJiGFSjrt/Xwas8nFTIkBX33mxe7k95aVx+TvZUf0zbra1JQo/W9c0MefE41uo8LKpe8TQjiQTbshKPXx9ZMYFMVAiVV2H8fES2dj9B+JyCnVSuClg49pLywZGmlUTcqj4puod6JC4GtWqQY8Q2Rq7tsIbIWNdrAgGLT/SmeOknZBAemq1INtfG9z2qusk1GhFsuRiroOXKfDEs7g2WOdMSGM8Drn+0lXSmgjzZZbnZUb4am/P4QEz1eL6Bw3LzMePnw7pPgvfxHObNbEstPilq82InZ2bjLxF5bvNVj0WCbSo56vYxgkWM/jSMpi3CqzWPEcbAYXOjYIVRS+TOj1ME/tMexLCasGuKrOSY8euciOhamuLFDTUwbksvcX8zfOEfhu51ExDchsgOKYtC3gsUvgHbL+q0Vn/RLJeaOg2F/Asmr+QeYj94eLxbl/RDbOVdKxdI09ns2rar1oxuKVGg/q4hd0gZHMgz2
 ZG9R6Q4h
 hjrKpp++kRBZVltBfYtyvn6HCeO8+wJ0sYbZQ8BVbajZWjZLX4wmvgckK7DQ3kwLNRMQOta0qRgHc6GB2+pml7YOvxfqVHZc0RNsg7Xa1JHto7HokUCzU+ozcMv9KrBdu8NWrHejNEY2NQ8rtcPd0qe3JbjZrWgQm11Ah0rCgB7UIGONB6VD4QbskVhIJf0kpJd1E02J7qMDXMOwExGkJtSmTDOetWrXFydOpwEFzMyyHsJBmdExIC+0W+hSi/LnsRnluglwweJO+CCJeG4VKntAiGRLlUnp93wVYQai3wo6NajyCNp0L44OAFmOIhs6WJsYgClBFGR4qasf/AH49QdBYZYBTsxm7Yziqh5kyzfeSjPQoG3C9ODkNTk5G55G0NRYwmo/GNuezyDRT3qqZh4iiiSsvGzcVw7X+5+6yUz05ZHS3ClZP6CLT3S2FGemG8jNY8MPfv0wlChT6x8rB5A+TCIlEGaR1B4hfg0lTOx2OelnPejq5KZ9zOAPJlk1sRjfOaMbDUpG9izLFNA6cQCS7Pfac+aWUMHuJJ150pBCrzwEuXb1GU0Mt/G3XoHWS8WdLVMk+vReaMtGCLa6u0boRc32NFQwSXRRBEtZbWu1c9JhM5elyFT8sMgs7fGPrl2ZZRc/xeIREzd9RZF1sd7BrMOEIH5tfx9rf8mK45xNu3N/TiKexyzgIAVyisffw12RypEhoW5ILrX+ehY6cMHRvjwbv7KnAY/napv6Np7WctknALmqEI0g6OcNRENIfPVA42/6H24JzEk2xrVHfRwWppfTA+dpe2Aea
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 9:34=E2=80=AFPM Joshua Hahn <joshua.hahnjy@gmail.co=
m> wrote:
>
> Since commit 4c0ed883e051 ("mm/page_alloc: fix defrag_mode for
> non-reclaimable allocations"), allocations under vm.defrag_mode=3D1
> that can't reclaim can only fall back to other migratetypes if they pass
> __GFP_KSWAPD_RECLAIM. Because swap_cluster_populate() doesn't pass the
> flag in its atomic attempt, it just fails whenever there are no free
> unmovable pages and no free pageblock to claim, even when there is
> plenty of free memory that can serve the allocation request.
>
> Use GFP_ATOMIC instead of __GFP_HIGH for the atomic attempt, so that it
> wakes kswapd and can fall back to other migratetypes under defrag_mode.
> Keep __GFP_NOMEMALLOC though, so its watermark doesn't change.
>
> In a VM with vm.defrag_mode=3D1, atomic attempt failure rate across 6M
> attempts was 99.7% without this patch, and was 0.005% across 20k
> attempts with this patch.
>
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap tabl=
e")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> ---
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b6283..778483e133bf2 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -587,7 +587,7 @@ swap_cluster_populate(struct swap_info_struct *si,
>                 lockdep_assert_held(&si->global_cluster_lock);
>         lockdep_assert_held(&ci->lock);
>
> -       if (!swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALL=
OC |
> +       if (!swap_cluster_alloc_table(si, ci, GFP_ATOMIC | __GFP_NOMEMALL=
OC |
>                                               __GFP_NOWARN, true))
>                 return ci;

Thanks!

Acked-by: Kairui Song <kasong@tencent.com>

