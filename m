Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFCE9606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SSdqa7Zn
Received: by kanga.kvack.org (Postfix)
	id 0BE916B0627; Wed,  2 Dec 2026 15:03:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06FEB6B0628; Wed,  2 Dec 2026 15:03:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA0A86B0647; Wed,  2 Dec 2026 15:03:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C54586B0627
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:03:25 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 384DB80481
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:03:25 +0000 (UTC)
X-FDA: 85500117570.21.B4E72BD
Received: from relay.hostedemail.com (unirelay10 [10.200.18.73])
	by imf04.hostedemail.com (Postfix) with ESMTP id 242984000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:03:22 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796241803;
	b=IlkPf8SM95icNpIjr8t2Qs4fkJ0mQ53XXDgyWDBHSmBc2uJMeB/s8GtEv/feAYMML8x/fv
	cqDfc1cjy2vuYlyJe3u+zWB9HA8uZ7PqgQMS6KDgWVxtiQca72DELh7ftVq73VQFXX6WXb
	bMwQwm2ohvrwPIDKdAMx5w3C0A4wU9A=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796241803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FJrEO+e96QjMgcM/233cOVSDs23LcEUk+BGYLSeLPB4=;
	b=bjue7GiBstrLixw7xynzjk3n02ev97oCPZK9DLPykDfQS+ygyussAjjVLMNbQp73ws6GP+
	Cv18to1Jw2zyalDAjvvJzXXV+NUVqlm0phrT0rgGK18U4M6VJwEs8C8INSI+p4foS+V+oN
	ZzYxHLCyY4w8JXpNRVqFUN/f8EHO+Tw=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=1")
Received: from relay.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AA04DC04DC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:03:22 +0000 (UTC)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 728C780487
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:03:22 +0000 (UTC)
X-FDA: 85500117444.03.CD4500B
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id 53DA84000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:03:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796241800;
	b=DDIzMk/zfjKcGIkvEU9vft7/ktR7mg2oYxmPNxumcOlGgLJpUdPIlmzpUPcmyLG1p5V6V4
	W8Za2f14GgX7aqrmyuAwav+w2CST842W8N5klBe2u5216p2fCDRq6TZYrFwUeGuhzKFhUu
	fC0rQdz5uW8TGgZjSHKaNATLv2kAEvc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796241800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FJrEO+e96QjMgcM/233cOVSDs23LcEUk+BGYLSeLPB4=;
	b=PTSuQoiN9/z1j6vZ/yPaMuk2mZriFFsOkm1rtNBmPLuiXTnVya0WyXqydr8EadyGqnSl73
	qCEch5FDWMR8O6nlaEIneUBuzVqoyHE5pOXlNlJDNljcSv53LCdUnxZQeUhci37uGcEq3O
	5jSdE0Fnyic/EW5MGBsVfHhx/pgQMao=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=SSdqa7Zn;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3CFCB1570;
	Wed,  2 Dec 2026 12:03:16 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C253D3F86F;
	Wed,  2 Dec 2026 12:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796241799; bh=UiQhi1q58eD+W38/V353gs9hIKPjygdb9qjHoa1ndTI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SSdqa7ZnNFPbNp/fyRTY8vYyrxe5EE89nTJgTdk3AY30+ZQHioYOpFzRsiBZ80J1a
	 MX0vhrotBMOoAjmo3zxRhEaAKrpCXGXRyznKlzvsWelhpmwiFOyyPjd/lShLVr2tB+
	 Ckm8D4WRsgZXOGuYvMvxaxdpMRyKQuAimED0KkqY=
Date: Wed, 2 Dec 2026 20:03:10 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org,
	kvm@vger.kernel.org, Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
Message-ID: <axB5fhoV2W9lZmZy@e129823.arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
X-HE-Meta: U2FsdGVkX18MLCTR014xzssYzb/2W1xuDNN1exyTZmvLtEfuoublr1u/RL5swYSyqU5d0Y+wfx8JUbmnyPsl/2Iyrgrv8jmzdLU/4Dr+qgklE16rONwbBxczPD7DdinkKdCGxSH5LXeYTOOyMrcEqAFNT79VUT9kOKV8cUYrNwcXzXznVTpQD8RVJIVg0zhdMApHiiLg67IhU33aeggyOpqRqigKiVkijAZBm6lHzpDINyaZ1QlfGVpXvzFE56SJmVDkJT5u4FLT6lux/k7M8gMRZFCkSp2w7thaM3kyRH5NhO+AwIKa1h8PE1lUgY5smxrEy++gNMjmo3a4hLcMowYHeHG9ok9V6ihMeun7LtKN78m84qEz0QG3KdMZsBxhixCsX79m/g9WN4LbhNI21IDqs74+WjDZLbqwqXbI9GvxKcZ+EN2T016PZFINRh8ZY90sPUhxJErROThb7nBDnDztaNxvW+AkRXMVpU5pHlKOBaL1Je51zfzofUNo2vm8VjmUO9OxivpxXQNLdkA2v/0nCGPzujDmFis/CVhwvrG4YHeYi7M9JI/Zc+00HD/QkkyDk8V5r5sFt9iR3gV5v8e9fSX/X92h8Qr2VTtebRt/u5uJKB0qK37VkTP+p+FMniYCM00nTYpC0r9d9+fQYigWFQiHTDynbvgGofuzs/GkM9yLqfmjN2amBJgegpwIveJ603D67jonZgA2SRdJFy2RzRndWCQi1uAP5QmxgcRPD4pmPzxrMMWYDG7aHw2Fh6mNzfX4oXAry7TxZFZTx3xKwVjTwtYgHvvnpnJHXnUY8fWNIHI3AkOBu7wNrlXBLYPt/zjyLDgcJeagFRn2i7QNplJ/CAslaGcUJVRXqVFQOtwpSASubAn6brwzzN5peVBXNcRGutP7fTZI1Pp2A8aw/hNgeJoko9pzNFk4VYHIKyt0X9qbzcMl6d2fa+ihNiRe16by+024YQ9GUo/
 D1g7cMme
 vhxJm0CCqSNO0cHCoiZi0zdGl5+sr/t5slSHD6Nb7yZ8QrgaAYmcT371Y9etL+ofEj13849TFIw7PI01Vt2jruy0Su0OJHZoG2tSK4SspKAIvoHiVrJahiENfNQ2/eik+kU56tz+gJRgEkK4FTnXsSAuNPR+hQIbVGQy5J3DvXt4jrWv/Cbo6A0LWEdnWtV6FiygjoNQt41q1MsCi1aG4Pv9/qNhDFIp2/vpE2Hu/Gm3YrQjKcyxmN/PrUhfMUE/mT0V2bDkpeXyyAPZYAOXqUADxgZsJ6YCcRtBls3HO+W9drxTm5atDiKeZz33lmDZc+WSSQLcMkbhuXEoIGRH9bHcFq1nYn0EhrsUYz1/j8dFIqDuXb+gp9Js8KjMtJ2j6gjRK5vpp2ZP2m3ZnXPlm881RBSqXMUKsFDsC+Ul7r4xbrdxWeG0nJ5Tsvuwef8xXciJ3foElVS+kLk1gurKrcap4mQ==
X-HE-Tag-Orig: 1796241800-574895
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 242984000F
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: b1rtkio5bp4kk6yzwz38ibuqsjgwry3f
X-Rspam-User:
X-HE-Tag: 1796241802-683680
X-HE-Meta: U2FsdGVkX196Y1rTcCOT5yCYfvKPxLyfunCa+Ue36bXicMpOXNFXCvE86Ttkc1mb+yp2C2MOvnxkRFdMMHEnFR7uLM3XEGCU5J3uEsmDzb+l3OpUACfdDczsbk3YzK29R2A1wzSx4QaSowOilqSq+aMYfl4avz1PWpI5L4L/iRipzhlmvjIWkUfmD1/XBoyu6Dc5G8WPT1KflWI1JbPE3PbaPn23ml7C4fCCPxJPUNfufmyhOwHrQOPp5JV7fexwpKdEQ9Pn9IFzbP/okbvHvMM8RnpjHtMwuq1y5excFMcVHYcN/Qe39UdA0ELNGWmRoq3Hz2c/Pu2SvB7w/mF8SDpLRJ/yxBnDSp6LkFUPBp03YeXUoOXPGXaElkKxkSgsyfh1mNaKqd+iski0ANUZYkFk3oX32297x8aE+hQOJ/bWgRONN64smWz1j27mZYmALYX6jUoexrWSIqpD7MhPhDpqYdfe01+4GTAj31jAWZ+BPa7TczYFwVt22TP1m1d+vtLXxb0SxJrf+3N1/STVEL8QwQmuq+1bX4DHqgq93WjcxytojKMET/lxWk39WQVOTxoCztFYZvz5cW/kRUGCcw6nx6G/IWRBWSJ2F8zXVc0MianOiOIitbynp1+40agm08KSMsBFy/Pqk+NBxFuCpGvz9Uiz2b4RJ/9T+Kc6Ymww9S/zqddtGHy98raEyXIJdP7jzy14BEz+nLhzGJZlDNe5IJktxQHm5oSSGnBfMIZW3zQvfUES4Lcvu4rsQ1OzrebxI2+Z0fwTCbPPoCHBj8wYN8zcLDqpwMX940mvgLI002KksSrhjn9de8rtLl28U9Qz9wfOtSHpx9iYBxoYupee5CEGBWD2jLoEFCug9P2SGQ8Q+YZ974a/rAFqFTNKbLZhAzjED1R6h92TGleOFPZXuw1ofdw/Au4cbSpoXsl63OQsHm2rqgw0Z/0h66ysYrLMEyf5CrOgeaCrWxp
 MLVMRWHo
 gQZP0jVSHPg687S4K1911bjhqDej3UNTsjWFVYcBKEolgFyzEtneHQ4BI1aMfr7hddK8uzYhKj02J5DIYjB4BUCZaGE9udg9CtDP3JM/3VE9/iUnu8fNz+yUouaw1QozCAqcjm/u1Slz0pnp+mIUHMHgDaWlPhnzLEfwkw+SVaj6qA7VUr25kkqCPvMsz0tqrqIqGOexTGDfYIKdKDtac80Oo9kl+rC+/DaiyUcUEo5+qJsZ7dVBvm+VxqaPCCqIRgJd/VSMlIK+4VYRq8S4BsiVx+rU7TTURxcJyiVCQR8CqKS+72KKrVFbD2xEbkZW+PU/G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:18:12AM -0800, Dave Hansen wrote:
> On 12/1/26 13:59, Yeoreum Yun wrote:
> > Might below fix above issue?
> > 
> > @@ -1750,14 +1750,19 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
> >         /* Map trailing leftover */
> >         if (start < end) {
> >                 long tmp;
> > +               unsigned long tail_end;
> > +               unsigned long nr_pages;
> > 
> >                 pud = pud_offset(p4d, start);
> >                 if (pud_none(*pud))
> >                         if (alloc_pmd_page(pud))
> >                                 return -1;
> > 
> > -               tmp = populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
> > -                                  pud, pgprot);
> > +               tail_end = min_t(unsigned long, end, start + PUD_SIZE);
> > +               nr_pages = min_t(unsigned long, PUD_SIZE >> PAGE_SHIFT,
> > +                                  cpa->numpages - cur_pages);
> > +
> > +               tmp = populate_pmd(cpa, start, tail_end, nr_pages, pud, pgprot);
> >                 if (tmp < 0)
> >                         return cur_pages;
> 
> I don't think that's the right fix.
> 
> This will stop populate_pmd() from crashing. But it still leaves a chunk
> of the mapping empty. The logical error here is that this if() assumes a
> <1GB area needs to be mapped. With no 1GB pages, it can be >1GB and
> needs to be a loop, not an if().
> 
> I think populate_pmd() probably also needs some better sanity checking.

Sorry. just for a making a while but not change the if() to while().
and yes I think it seems enough like:

@@ -1748,20 +1748,26 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
        }

        /* Map trailing leftover */
-       if (start < end) {
+       while (start < end) {
                long tmp;
+               unsigned long tail_end;
+               unsigned long nr_pages;

                pud = pud_offset(p4d, start);
                if (pud_none(*pud))
                        if (alloc_pmd_page(pud))
                                return -1;

-               tmp = populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
-                                  pud, pgprot);
+               tail_end = min_t(unsigned long, end, start + PUD_SIZE);
+               nr_pages = min_t(unsigned long, PUD_SIZE >> PAGE_SHIFT,
+                               cpa->numpages - cur_pages);
+
+               tmp = populate_pmd(cpa, start, tail_end, nr_pages, pud, pgprot);
                if (tmp < 0)
                        return cur_pages;

                cur_pages += tmp;
+               start = tail_end;
        }
        return cur_pages;
 }
-- 
Sincerely,
Yeoreum Yun


