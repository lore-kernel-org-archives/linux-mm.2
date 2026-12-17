Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0897B606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=dcp7RO77
Received: by kanga.kvack.org (Postfix)
	id 851D76B05EC; Thu, 17 Dec 2026 13:32:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7EAB36B05ED; Thu, 17 Dec 2026 13:32:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D9536B05EE; Thu, 17 Dec 2026 13:32:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 469086B05EC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:32:08 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BB2ADA7F4E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:07 +0000 (UTC)
X-FDA: 85554319494.24.F4751FD
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	by imf03.hostedemail.com (Postfix) with ESMTP id D73BA2001B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:05 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=dcp7RO77;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.217.47 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797532326;
	b=aM7V8/nW8uT33Gi/18/+WhZVZ+g9kMzJOe8dRd0ZrxbsNj2IyDNXip3CASfZ64lsnvBiiV
	s+Y51RH4Bgt44+to/MOHb8/dZt7AP0v2+O1YlwnK9lPyJ8B+OAAf5cST+kRz42o/1122ds
	jwJf52MarKWi7RsW0aFDVYpoiEvBTDM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797532326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cktlUJsH5fKwHuPWE5W87rbG2zQkTOTvkpQMm+CwY8E=;
	b=TirWGLeEuHFte5MnItpzp2Slhr2vij4Cqi6gdwpmyOhAN02b95dpgnHeTM2yqwz3OPxQ30
	C3XNxDvsj4MJmBgpsbb7siUD+gjLlw5aPjGMZ6DLn9/RhMcrm8ueCBi/S+VjNGwX3BynaO
	8yOK60ZvibEfQW4t8enY4un3/8SHx24=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=dcp7RO77;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.217.47 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7dd738aabbcso203338137.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797532325; x=1798137125; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cktlUJsH5fKwHuPWE5W87rbG2zQkTOTvkpQMm+CwY8E=;
        b=dcp7RO77e2lVWfy0dIN3aKzm8sCjwAjqIQ1j84Cu1rdfEc4ZbCa5m7AlvvoHYZGOxA
         BH3jpaa37pA8DCC0IFuVOu3UY/ZYru0R9K9enmibvlg+tom+BNBUtkRA22PpvMZOnste
         44cnkRtwIuHSwgQASfGWxfR47wNLAQztYrBIWORnM/E87Qlh5WUspvRA3fOr5OXFEouL
         eGm/PdkZLePXm5ewP5yaQeYhaeDPRssyUJiaXW0pOWFOikeOrNLuoVfTKPlkyAVi14qi
         0Bh7nqle0VYtw1oMEHZIOZjsrOsIVaJ8e2rHWrMQIn4k2c8DWpcMEYT5uvalrZAXZuVc
         IHpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532325; x=1798137125;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cktlUJsH5fKwHuPWE5W87rbG2zQkTOTvkpQMm+CwY8E=;
        b=JgYaP54k28HYhfQ0WCbWTkJszn/QwAYMgDRJ6H2rOmJncbGiSWajq56Xz6e4qW8Jpa
         eOeOc90uGGsLa9k5fwvb5D0ZS7+nl9lARjASEjWSar1lhnIBGzzSklAYJf6pCMXPL0Cm
         dnEPeR9nyUKQUV7g+cb/ARwvRHgAd78idj1ussONF9tBT7bfNUxQuTzvU5pdUPKcrzW4
         fLL7vwzSQsg7+4ad5g9A1pmgLvk/22qmCAI3bT7wLQe5ORloaWFSKTT+SeKli3rZ1b2B
         cgKnd5ZcbwNwYgoUR+I9k6QjDYJa+gC+3kxP4/lAqpazwPJjFsJc4eum6rCmSh4962sp
         tJbw==
X-Forwarded-Encrypted: i=1; AL+hErFATpOoNqN9RvtBEiCTl1GmOO3Mx8ZW+fwseez2snEmX3AloWt4eSM5f2BqH4j86mP8MhyfjRvbdQ==@kvack.org
X-Gm-Message-State: AB4q+uFYkB3/jg94zZaB99j2ny1sx89yKsYxgYOy1c174EiFMduEmRRi
	ZYiM+5jsaw9ggAWfz7crNbN6ecLHu+tCwIqBPzKScwlGZH3OYp+CcSEIgP90dtYv4ac=
X-Gm-Gg: AZFdTZdTdlAjShD/NG5ymEytF5zKEwLXB4lFH+MoBkB9QRi8/m/QRulvMWFW3bbKSDT
	wlDtgF0NNj1G6YjfthIpLnBBHFxk/kjKAwIQA4P8cI7zqbrXnaSShvdoLTV+tzjNWEePBWBA6a/
	+WSzMARexMUK9aWIcp3TMioHavgVj5Exa2SW/9EZCyIrIVl8vum0ZGtfqOxkWaGLB6msbzKzVxi
	jFOGlhm4urHv6cn1xufd+qnqBtlJr8VCvJrvMMg+5svalSokNCFRi13lAhQxH8ZZgvxSg+bhYTC
	Zfc5Mw2JEXZgB0c7+vZrk951HFWnMSR25RtRXS08sz2iM5oQZG2fRAl8YqGsZMoaq19pDJcjbBa
	ll1Nt3FRFAgZ9aJIk3ot0RqOP1PJ2fuzwp9vStmVDVw039ArM0o2PGrK+GLiJhwitg97O5sDnCP
	1Vn7NT6DbhIy+oEYUNw49vJweikogF8iS1JEG/z987g/TDb1hOCNmDPD/fClntjPWnnJR/I4dY9
	K00kIifUn+NVo72dytxbuNnH7VaJKdIUKXp54qls0ATk8tatDKZ2OA4fvUIx+zTDUSIlEa1K8AH
	C7Sp6wOHRMD9V+mhZlgPVNz56tqy8PJIhsXKsOMI2rOZQB3rpHIF2ByQ4qfMCN5CjvfPeI3Sg2c
	Xsrxw38NcnxwO4LZ+8GSIVrFcUZE=
X-Received: by 2002:a05:6102:3f11:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7dd6c1e946emr1639293137.23.1797532324817;
        Thu, 17 Dec 2026 10:32:04 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm475807185a.8.2026.12.17.10.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:32:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
 Manas <manas@hacktron.ai>, stable@vger.kernel.org
In-Reply-To: <179753173962.2329398.5797303452277620708.b4-reply@b4>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
 <179753173962.2329398.5797303452277620708.b4-reply@b4>
Date: Thu, 17 Dec 2026 13:32:03 -0500
Message-Id: <179753232350.2329398.943467758724804856.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: 1661ixqeptdpyrsaceethtww46ef8uw6
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D73BA2001B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797532325-663876
X-HE-Meta: U2FsdGVkX1+eS/d9BtaU43Ys7kcPoocEDEgG27IXh97RLg79287fFVXPVMi5TNi4bYBMzvcHTGQDatwRHtDmLVxLF347uT6PxAGlEoKT69/ufr1x4lgSZ0dwnM1WoIh53tSUR49e+WYXfsQ8SBX/OPsO9t4ElnPNlgMSOtM8D164pT6dLI2bIDaS1N1e6rhw7XHn0pLmz71ICBrmEmrz9pwfUt3ZL0EHm42/nAZJqOVLbjUgd4I76Ip2fzfSQWSLpR0RXfxII1dDM4iMLnVwiKsKNhrNkBvMpxiaQOO17WT4X8Y5JzgNndE8TpuFq+mhXTdmAJnMOMlr27FgQmo3kybSCKR/2cNAGq5IVUANKl5Jfoia3LKQ6LOWUgeeDv23cOT+Xuvw0CGxZP17Dv4Nh5nbpDNYOxbRdD2S8z5iWUq4x988tWzGX1oaML+p94RkY7RaODdCUbV3noGbYTAYKjUD83LAbIbZfdrnZPqA6swegO9mxddxtAeQ7EDEbtJiWk0qvitXi15Fs/yt+6EokgytT3w/25kzwThXjh4Y0UP90r+t0SrCmAEprKJrUHwcoFxFq4B8+yhoEO5tcd7UE7NpCAyYOzJdnOsjihoQ7JYBYRZD8xUlUGzY2vVpZBUV1FfJifbhYdPQ4yX8wUXwb2Y951E9i+1DQ98gZppUjfUGCXLbWZq1DSUJOkid0b351y/1fPHTtoPRcXR6vtU0Ip2nxxGREIn6TWegB9dyiyCDA1l4Z7jExNmGCOko7bIs7uarflVH3I39NBPmBi9Va9Z9Rb0F8gP9fQQ4P70dyp28yvmV9Nv8e3t89twVbIWWD8RXyo/qLNBqZ6DqgkJBVLBRzFZX8Sxf2f3GQzO99/wqFy8BBOroIIgAbzc9GjjyiOBIF3vkoZIBbXQUypFN0JBSGNtelsDx3XzMn26JljbGpKQ8Zlm+OgLF45o/EZxfBEyKmCNGTwNX6BAvnCn
 5rVej2Ls
 UmFqsmO0r+NCBLTBkpQHVOcgu+SWVJwDRVSB+9kfB0GI3PAu2Jp20jQn21dof4XFIqf9u4srzuGpKEIqV8+WlklSQmFbG+m8OgHfROA8mavKtQtLHDH4+DMaiCrved5w9HHK5Y6pa/ZClwzssrBfzg2QAfH3X2pEDViqi+29+Ew69foiXOCw909aebPMS0ai2Qp2BUDlHBrchDUBFkcp22uwCihEcdv6owhBZSwE/yg2Bgb4p9mBuDHOOP0yluP6RzZwYDpen8jW+MTvBxj48gDWc7aoVlsl/M4tgObfEXlHSYnO+YpO0qhMxkCt0BCqxPSRNANT4gN4FWb2gD7wUoqe12FnskFeHJ+osdiqR+1M6U3KGQSMFx0Zl1WeN7gXR2jLUSaqRJ9pom4LUJ22CdX4QQ2+XIZZXHTOzCIjJstqaW22Hwl7go5VqOkqLBg5ZG9YlNuHHbXxoIKlsPpXNp2i6JdEOySeMHm72xqhUaFop2JweUXOvN2QdW68xgyHy2YvxGBD/UuZhCxbx85HMwr6/uYIrguSmHlPpvxE95/ccBiewktqP4PdKHYl0IWrkBByp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 13:22 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 16:26 +0000, Lorenzo Stoakes (ARM) wrote:
> > On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> > child, leaving it unfaulted, but retains the parent's page offsets.
> > 
> > If the parent VMA was faulted in and then mremap()'d, this violates the
> > invariant that an unfaulted anonymous VMA has page offset equal to
> > vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> > should the child VMA subsequently be split.
> > 
> > Reset the page offsets when clearing the anon rmap.
> > 
> > Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> > Reported-by: Manas <manas@hacktron.ai>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  mm/mmap.c | 2 ++
> >  1 file changed, 2 insertions(+)
> > 
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 7618e72766a5..0471c8d41b71 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
> >  			 * don't copy pages for the current vma.
> >  			 */
> >  			tmp->anon_vma = NULL;
> > +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> > +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> 
> tl;dr: sashiko just wants this instead
> 
>                         vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
>                         if (vma_is_anonymous(tmp) && !tmp->vm_file)
> 			        vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> 
> if that looks reasonable, feel free to add
> 
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> 

(to be clear: i've already tested the above change, reproduced the vDSO
issue, and it solves the SIGBUS)

-- 
Gregory Price (Meta) <gourry@gourry.net>

