Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81736606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIz3Je6r
Received: by kanga.kvack.org (Postfix)
	id 895806B05B1; Wed, 30 Dec 2026 10:42:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86DF76B05B3; Wed, 30 Dec 2026 10:42:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A9D16B05B4; Wed, 30 Dec 2026 10:42:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5B28D6B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:42:10 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BE1D7A0BAB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:42:09 +0000 (UTC)
X-FDA: 85601065578.09.FCC2A57
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 0646B1A0017
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:42:07 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MIz3Je6r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798645328;
	b=XSA+Tp2SPqTJDAarDhZwybJNtDygt5/2993PFBOW/Vqa1lX86nJ/7c/ibuqOs+zjDQIr4R
	1kT6ez10VySUeKFthZ4v0p22I3tR9+ZopnDcHcv4OqdAm9fpqWgUH48cCxmApfZCzXDvTo
	QnbpBVtmhzqmZ1mYKxSuaGydtlOdmyQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798645328;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+DEAf8k+cIHL2sk4E+abMWsyH77ZhyAfn0vROKWyilU=;
	b=Fay80cjiPgvprAdJpKXW8gVedJ08l1exu593bfmnhjZlHB7wT4AadwzNGssw8k4XgeNiIy
	y28vlus/tu7Ui1+HkwQV41DQgfLvkncGHTsUdVutnS8e3zvrm124yHhjdsq2oetV3hsQJ6
	rZAsebdafF1k+SFqplCi0/Kzow/hknM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MIz3Je6r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D86F60E34;
	Wed, 30 Dec 2026 15:42:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC1D1F000D9;
	Wed, 30 Dec 2026 15:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645327;
	bh=+DEAf8k+cIHL2sk4E+abMWsyH77ZhyAfn0vROKWyilU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=MIz3Je6rLfWjogxg/+NiTGL3qA/txLInjAaaC0ETJ0LPqSV13AHyTb4NSASjW6+CE
	 gJC7fL+Cfzqk/vMeggWZ236DY6aVpNLQmg4o7h+VSyb+Dvjkq4sTIxY+8kW4WhNUWR
	 TQEsky21kOZMXVqSZqpeFDbpTPrXF4E4x+mIDJnx3M5VPRuk31hAS4r0CGlz7iilXP
	 FuVEUh2KRPLagOd/QTYbYWWBZq7T4G7nzqzaLNE3EHvr9e2vIAfAxdwi03w7u9Eql1
	 LcqwVmvjmvOtUX8LAUH7uX+C6EuVWI6WJAjsE0RheyT6/bLgREKwo+90b2O31fMask
	 jueVt/jzOukGQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 2/7] kho: account restored vmalloc pages in
 NR_VMALLOC
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <179861776034.2345675.12900014454240923729.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-3-tatashin@kernel.org>
 <179861776034.2345675.12900014454240923729.b4-review@b4>
Date: Wed, 30 Dec 2026 10:42:04 -0500
Message-Id: <179864532431.942462.380426446574941121.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1814; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=7Mk5E8sqhgmMbnMGllyJNTALFFY3hXPBn43VI+qfPy4=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNSZMzCGN2IbR0EcmSydhZZY0uG43UtjyB0jji
 bWiugM0ObaJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUmTAAKCRC7dyhM23N6
 3n6dD/9BuR0gca1+S7oelUXJ7cA8aO/iqMwl5VVzxe/gWd8+HZK9xijmv/2Rbi4VVHMCDIt9utL
 D+HltRIpyKGEJIPLGDjhaeWGfAQi7PlSpIBMKlQ3tnGX88Fhw5X/x1zOGNn3wUKbabLmx8r1G5t
 ptGBQlZVNqCyIf8GHNbmoBW8gF+QY/S2TxsknoEH2QeYWJr7WZX/eXaPxQyTCV/PaGpCzQpBPGA
 vxfAUoT8gna/8ybVN8PAra4usmLmqj1gOFNM2w31pR5yGR8gclDEbjkIar/0dUPR1Hz/hiCLh5t
 9hafnZf2wD4Sx0j6sx/ItL4/qBTriMyEpPdaeCXaZ5KH51PjI3Ep3Kf5vUeB+nTjpWnuqCTxZ9q
 qz9Q540AZtrUW+DHv3qd29TpGZyuXOMHxoriS4QqzVXtoGbYzxwL2+8u6bQB8DcK5F5OTLvFelH
 v6Y49R2uPwWUm74HMj8IQHLOK3JqN3jopKf6O8p+CUwELdvTWvzGjEJYcWAgBgFAwHU8VRblsQD
 oDfsUEqJqrknLR+qEwfXodCBx8Hz+sB6MWwbdb4agk4Flv3XfXXi2PWNUVAZiDRVSnE+S1V5EgY
 XVqVqeI+crZhXsG0PeLC2wxNmOYqOfdDVJ8kfJ0ZEx4C5yfotASMc1UwXlmWb2BvslikaL6GmsJ
 UfIU2mxzEfA+4zA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Queue-Id: 0646B1A0017
X-Stat-Signature: xsihzryx95xmqtsggc45zbpohw4cdhqb
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798645327-645914
X-HE-Meta: U2FsdGVkX18pKFtD+JWlZH5SkRbDyBSh2/mkOSkszOVPNVrLIuDc+yOtvckn8UZRLTDrn36u48HgsfZiEYipsa4svl9qqhmqXsnXXgh9GepcOxbRyrDgyBEdBOSaTPeZGla9bcLOwRimKS2NoDmr7BL445R2qALrVGrKU6HOjVLX5cFAAwIOk8x8y/x4ciIjsNQvSsrI9gp4s91S3kxGVdHgRA+erILGDDXasA64nhOMa+oP55+zVMUNn4H6wPREu4O56szBU3mLHP8vhA3mo8FCFDJjwEKEjSHU5WJ6mQZyplk//0FKrL+04JDj4MTs/9mClwgjpQL8VKVJQsaN8tRVeC6lijv6XDt1BBBiHbsbOhvQ9FvpxVgLFefN2aDM1POBBjit2QshjNBHOgwxm3zk038UhiNnKgbbcvicAn6Jh5v1dwt88ogey8dEX+k22RzsgwGThO6Ua1kRd2Bp1MjyCvamLj9r/cESs8Xu1IBa9H0nxOvcTXhXf7ec7xwr05aQCoNZVTUEg1vsBAX4zSJ+v0ITHpnwQy767iIP67x99/OB7Kfj5EyRQv9qtO5QF0s50X6XQuXNNPHEaM9zBoJT+HEJNcbg2p2U+RG0F1h2YGsTZE+zO3cCNDwVU2ugUgyOyHzEa2//O2/7KbW1lKUeCmMjKMQ9iCBgPo92VAqUuPB7o/COYDEXAca3e+QmsACFjx87sEwIIU/SuJGLpyz1JUYy1iPTtmNA+GhP6tBliO14eKSgTMrv6SWUTzF1BZ2Vog71vRixJoCwMLLtdkl8D+E6GfFps4S8Cb79dCklk+ZRERRTcyGf7f2mEbqeLxU/5s6T+S+dLByaSYEdC0DuhQp2Pyn/iB7E8mkvxviQhKxrxOVoWfYPfWIsECycaAhbphLh5zQ4M/Az4PUs9CcJC0psOgSyx41MJAKCcCzdNxEDO50Q/midkbhYErSfJTAVrflCEGa5CVXEwTz
 jx6ySWxZ
 Si2OQjNGhCEsml+OiNr0+aLM9H6lxX8zGnXLoOYNHIGVIF7TEflfXOIovu1I39a1XAm5dDpY4szDcp4lnQN+rmvHbgr0py/nj6K0Le1nVSSbBkfVpd9FX1n2Z8EGDZVFRL3Be3Nw38Ya9s5kp3e/DzpfUS0UuiOt4htun/pT7RyxtjtRPMfda9FZlLWhfPXs8JmWh5GksOdTzgOzzz6mgpAQdQbydOvgZkiMx1bUPN30D0BhTz/emEVbTjkgDiw9cBzXJX5035E7+B0mDBF+eeHv9eE8qh06wdCU5TXPe0Bgu6ZoR4KL85SzmXNSZVoGMr6GdS5nCyZ9dBoLuf+uXO9T0Jb/uhS/q3EYCQ7yU36+cYXeiRdSZ9cRU9C6PBYbzsg501ZaX5ktU4v1XKCfnNZedbWVjgQ/geew2qFVt4kO9jFVg+dKiY2KV/4KAWFbyjv0o8EPhpURiZW/v/y8T6XJQbVksHwdlOQJM9ligHl1fpNovVaNbTBAtrJqmlgcITlWZwiWmqHy6ScmwF85X8y79vd1tQiInMxLDVODxsyumxU4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > Restoring a vmalloc area bypasses the allocator that charges
> > NR_VMALLOC. VmallocUsed therefore omits the restored pages. When
> > vfree() eventually subtracts them, the counter stays too low even after
> > the area is gone.
> > 
> > Charge the pages after the mapping succeeds and before publishing the
> > vm_struct. This leaves the failure paths with no charge to undo.
> > 
> > Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  kernel/liveupdate/kho_core.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> > index f185cf24f7d98..282821eab7291 100644
> > --- a/kernel/liveupdate/kho_core.c
> > +++ b/kernel/liveupdate/kho_core.c
> > @@ -27,9 +27,11 @@
> >  #include <linux/list.h>
> >  #include <linux/memblock.h>
> >  #include <linux/page-isolation.h>
> > +#include <linux/sched.h>
> >  #include <linux/sort.h>
> >  #include <linux/unaligned.h>
> >  #include <linux/vmalloc.h>
> > +#include <linux/vmstat.h>
> >  
> >  #include <asm/early_ioremap.h>
> >  
> > @@ -1561,6 +1563,12 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
> >  	if (err)
> >  		goto err_free_vm_area;
> >  
> > +	/* Balance vm_area_free_pages() when the restored mapping is freed. */
> > +	for (unsigned long i = 0; i < total_pages; i++) {
> > +		mod_lruvec_page_state(pages[i], NR_VMALLOC, 1);
> > +		cond_resched();
> > +	}
> 
> If we charge only the first page in contiguous chunks like vmalloc does,
> this loop will be faster and we might drop cond_resched() here too.

Good idea, I will update it.

-- 
Pasha


