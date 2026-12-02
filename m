Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44F5A606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Ujtk1MPr
Received: by kanga.kvack.org (Postfix)
	id 4442D6B05C6; Tue,  1 Dec 2026 22:53:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CE616B060E; Tue,  1 Dec 2026 22:53:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26F1B6B0611; Tue,  1 Dec 2026 22:53:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F2E126B05C6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:53:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 06A9F401B0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:53:33 +0000 (UTC)
X-FDA: 85497673506.29.B28EBD3
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	by imf10.hostedemail.com (Postfix) with ESMTP id E0134C0010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=Ujtk1MPr;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	spf=pass (imf10.hostedemail.com: domain of paul@paul-moore.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=paul@paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796183611;
	b=JxZ/5+O4mKr3XbVuudr9It3id4ZdCKASfqqS5h9FZtX0w3N836QXbfYy23g2qR+/dGRa5r
	qKgUnIUjIQBAOjDnXQnjJwvGxW/eTZY78RE4G3KxTm9Y+9Py3A+Gev/9MfX/v7ZVGBu8hO
	mvWSoZqikSJpYbZGPNZbP0ZRSp4drM4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796183611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	b=8hTRUtNMlaGBFANA8tXaf7IudYG1D5Z9KXNntOORsSDjYS8kwzs6JJ5ENj6qzafs8oe4DZ
	6OQZ8AsBS+a1VyA8Pggw0w14+c8ZDFWakqEyXSJL0yvbnwKJaX+oM8GCAaZrqidouN4tih
	9rvT5U4wwDR0A1sQshbXjx8gUxMdA7Y=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=Ujtk1MPr;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	spf=pass (imf10.hostedemail.com: domain of paul@paul-moore.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=paul@paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so5016860a91.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=ia/0jxXeHV98T7EChhtuU8r2+y5VAccm0c9n4j4ooQy0rsk+1weTSa+bJ4oeY2vdAn
         iN66PrAfsRS2mRhJ712pfJgXcev62gjL80vty7nACqtaOexSBMvpriyXNfmVwK/kJTGj
         id7w5UkQ2Hvyr7tXx790xh0v1Tz86Vxnbg5znUvFu+RbbvERrE1Wa8L1acE4x+Jxl2/Y
         DxTMwWy0yPflyyG09ugQ8dEJxJnjGhonnbDM9HxAViGS4b1Ee9W0n5Oxl87bLhI1wFPH
         8QD8QIN567c287GlPH1qnQEL39XciLr/PrzrzuuraSzR8H628rEK6ZqhLKwbzJ+tgQex
         hu/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=aPaMSHVK75vWf7X9fYG/wNQI0L6B00l3NLCs0hpiRcE=;
        b=ZKrWBQSA+8a2WsITvwWAcrcYW8Lbp0eN4M5q7ViiWBApxm17eOvDhKGD/GxCTtBZtR
         r3AhjpjdubkmtffRxpycXTPEMJ4mJMB/iaJZzOdcIX0klDWxctm0L+5l/TPvOCOHx303
         DNbi50jLo+iGhiwcHgS0bkEgRyScC86RAwmVu1Fl0j/vTRqXgagpezBjmoOwEcrlNm/t
         IdzhPsGYoA7KiQe/xZivoDK3/vqKkXnA/EBA3kDSFMMr3+Yrf36Y16VPWsZE6509kxPz
         YsrEIZHiyBZLFF6VzaW4KZ52QpeBAy0Csg12yI6Y7cx9bEupm+R3/o1EJ8CdIyXqWeMO
         eVJg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=Ujtk1MPrJNvh2RomH9d7pI4+r7NHtrdrItbd2DEoIuKrbExLNo2CdPyzIBNf+Ah6Tj
         FV0OwZpWTVYYjzOKwzxEAtCXxQJugMiuzXY9svw+Sap0CVuC2Qch2DLDDJvnnRf/Qfop
         09nBNkJzMZNX3FB4gpcpnRYHoZSitly/wdCPMdxhWiIT90Ng1ZvfFgXK9fm+trBFb9x8
         wVf0b0UDDXqUgsBF9fSZ6Uz6AqU9x7dtsZvl0LSUH1dhGOsoU3Z32zL471XDZQe/LarD
         x+pkz+DdtLUDaie81TF4kWj+NlZuWJJP2yVxlf9YOUVPz5MY84o4e3xtc2RrJ88r3qZ6
         E6XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=LtOQyhT8OWpwxOKY54YhTxUn0XLGWG48fIzXNMfb/g7qgk8o0sH5NUxYcenxJFlXqW
         4ucrL16qJeMmzklBDxI9RTualyTYs5/79wpjZlcoGrKr6G5kO4pWrgM9k8mX12d3rvvE
         b2q0SL1zEC/ctUx+/avGgrE0Y4r6ZBVdWopeVTjtSHo9FkG0ESOeaIBsjV0O9wbcgZYP
         Y+LqNtIL0z/4LCrx/IDRyAM0GKrm4GAckeNktoJRiQjHK5CeUEtjF7aN9Kz6SrjKZgB3
         ZRaZY5lhduHlF4GzJijImZ6L2rxz2cfexn9vZugiE+mi1eLRaaSSc4+ko/YIhRFnnZhU
         zeBA==
X-Forwarded-Encrypted: i=1; AL+hErHIDLzBaJDZsGyLYku7Q1ISYaa2+lfCoaf81MjgzHjow2YusiKDQXVjizngVw/iKOxyBDR5dIzYKA==@kvack.org
X-Gm-Message-State: APuU4Z8yMH3eGINoVmlM3qT7+RPIJMMxSBmAn0gSXBaKLZgdE4BYbcc+
	tJoevbWadP5rhp/8/rkqJlGuij4dk+uCHDrgtzuQBGxEOXkLdlq2IatAut3W1CxdFmptMEVmUM7
	T5l2biGXTZsZnmrVhOOrEKkNwSXotJsmCwJ5/auSX
X-Gm-Gg: AZFdTZdRHCwaF4NImcDoxCpxSKlfYtx4fnSeSLa1jYt4bmlqrkMFvcYRdMtT90cLQml
	vHEmxvpj+0zAhU36UA9AorlHKhapD53Z3TiK9ZzHkAy4WOUkxA/biUujKKW/t9Z0sxDv4B4R+61
	86s8aCifEw2rNRIbxAslDE9Ofhoy24/HabaE1z60KvQpdQDkINqByv+vw6lmtxCmCbWG6yyIl29
	BD3MdM/doaDIHxiNZQ3dMXYgCWwnzndg/bWeDpIHgwLUleBGrBYSJqLojMHj9ZckhF4eCJ/V64j
	3wZrpYzAfE7K8+Wswa858Dge/GeCgOf4DS6rqg669m9cFn9bgIjL0SzY2Mkf5d3kJPZ/1wxc4JQ
	6okq/WpZo2LJojEgeSnEblno3f8oCR0HOhQOkZrnsYgQV56nkrybBriNxxtoOi0/Sq0ut
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: E0134C0010
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: iupp1u9c4a15gpu4rq5swzeud9e1zqpg
X-HE-Tag: 1796183610-533709
X-HE-Meta: U2FsdGVkX1+sfMKG4z+pNnRGBSyeaQaYkZhStO8UsVJLnlW3uKSkqhAW7Z/yDSeYJwhVeturgz4nQ4US/FyKvIwKm1oDtlWO5FL40/x/1jFT5M5XU8LF3kH/VX0lsDC07fCPYBM9KKiVPvI+C8aw9qoCkpdqe1nIYnE27eeoWJme2T3uPG+NDqEBbR4BkORDyce/UyNBdL9s/eHrKPiwgIBJuwr1z9sxcxso0PzmXXBFNkIA3eFUg6ySTkDSt55ycW3/xDSCtyXAaCmC17Fy9D8K+TM2lRitscoAck8mFgmDsuzOPL6wEhNDHQZsGNFLKmVfSI6PCsl1z45lG+SzMIJiExC1X80H//Y2tnox2c96170qybq+kUougRhquTw/tEcRYVIkzuOekdly3IZqBE0vPzUhayEECDwzoeS3Wd49yWjoWPVdA1XsuR47gqiZ72EiIkP8jLL95EctOMNLAOaZawVdNuhG2TlhClOkoLPr7VNZRkfD9wMHlbETtamLs2T9JzA7Ygxd5k2oSwprKq++E3VIfE5yZSx5wtisLXBZJnPBXRwaTkuNcks9rfJ//CT2O13ju073kCAxF8KieW7pNw5fCbAMaqvrC90zuNRM5+650HElidLA4xuiiQ1uBfhU2peaSzO0cxPepeVN+Vi17Wyb3vLh3Z4UMPBW6MvRQqlHuLdRe/77BhIMq9X1/p+owoFyt6+Yfpa0egQl41SslEgyfiqwi91s/XEmNlxb+zUidbkdshLs49B+MNz4AZvqdx5aRvucyEIceNPi2UXU+zFV8vC3a6u0Lhs0Gx6m95szd56YaTSSjVo7rHmtBttJOZkVICzXZdmxAeX9//wIYvxPDu9Z9lG4mMTTA5DixcRxJ+GAteCFd3ceS5xsJnl2n3glsRMaKNzqtRONIiLnVnphft3tm17/MIABbAzrSV8ffm9MoyCXdvKvV5I/1z5EV45HdVEHfffyMXg
 FTQyjEFp
 9qNdxnzawsWu9TCxUBnb0tkJrZ8hqaxllyDeMW0rmx1dsVTkH5aRdGnEch8IL0FnmJLBnwHHzwttlcS3YA0N1PxOMgAXMheKJregPliaMq31dThmE59JfECwKDdL+tmMpCShxuBClL/dsssl7LGS+hHgU19fgmYNzvhuQlYgWutqkoClShnc7SByHJDvKVnVUYanmkZQueP5NQTGLIYQz30D9LP5QgTh0GNNsPKL9jvKzhky7gsXVP9umMjAvlvmdMNPnkCCozR1N+AizDqabx2mOXcfAdyv1TuLHuI6wRmDKwYmN4//rsUwW6N7RIgUIRmkTjCSeoRr0BTZNjKSleqzVtRFYxRSkSvGtum+BU3A3Pgo7XAhsAUC3mB/6yeRYUGvC0rp+AG6DNlkC/1otSvPaxRxSaE5NvdnaZgmK/aX8S+yeDhYTkejw8CGxFwNDQuxKp7mUgZoUbb3iujJQ2bQ50yNQouk/67zagiNQya2+9qvD/QmBNF5b2eBV88ISLpmhSsBuYKrq2njy9LHM20zd3xw0u6BHYCbQhWk4+bhBtELAMWIMtNr1cnTsnVv60dkC9VI83CUt+nmCXLA7aB69OSi5pIhx60qaZAHKk8Z001YdtHS6WpJgTTNo/H9mXspnZdXls97a2jh8W6x+E0M/k39CSpjFmcOjh9kyQMLGTiefFqAgaacXSHxql/2aYG/BUcptI/8TzIsN2tJb8pJxfrncUtuWiuG9VGu2LIosto0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com

