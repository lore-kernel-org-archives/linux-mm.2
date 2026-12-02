Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31FBF606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sE7W745C
Received: by kanga.kvack.org (Postfix)
	id 371846B05C6; Wed,  2 Dec 2026 11:47:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FBA26B0631; Wed,  2 Dec 2026 11:47:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C31F6B0636; Wed,  2 Dec 2026 11:47:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B22D66B05C6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:47:36 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 00225403BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:47:35 +0000 (UTC)
X-FDA: 85499624070.16.6C94A9D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3409D2000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:47:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=sE7W745C;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796230054;
	b=CVtHqdRH7/Ac6LpEECs75FO8uYfXd/OigH+P7wbQtI9a/WkBK7kp5uQOFIwJs35O0BrHJ2
	6/yUxV5VWbyw/9xiTHK5gJ0qWvYy2CoGZtwLuGYu8wcJEH4c4FLdi7tQ6yf9oMGHlj+0MM
	vJY48MMVfL2hxfOjQwobgX5R2qx8R5M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796230054;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pW3zjbmGXlzeMxGZpDFoTsqL/ZFwduuCstdLh41G944=;
	b=Berepubl8vgUsBDJ+zTaDjV6LWzWi6hPs4Zf5bdCQ4cVLKNAK24KVMWyjBqLx1cn8g2qGh
	n5AQd3xsz9arsWaOqjDCdN1yFsTlyOpZN5jCfbwmN8YuAbSKMyWVI7GJiGRXqHWilUiWtL
	3X5wFPxYY8Xa3qU+tzBtn2TgdhaiNwE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=sE7W745C;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AAD3B62914;
	Wed,  2 Dec 2026 16:47:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A281F0093B;
	Wed,  2 Dec 2026 16:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796230053;
	bh=pW3zjbmGXlzeMxGZpDFoTsqL/ZFwduuCstdLh41G944=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=sE7W745CVgPwUJstspQs7qODnN50kFcj+rjTLBAUGIDQZIdYhVrbKPqnF+n8nAji4
	 /xQpEFQMaWPRnqpHh2aXk6c1oID5+qgU86XKV37QsYZtqdu4Z+3yVfG/tBdxpi/hfr
	 f4u5Yr+bBjy30Bv8tZ5Ochlwv0wjTmZISXJzBLKg=
Date: Wed, 2 Dec 2026 08:47:30 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>, Juergen Gross <jgross@suse.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Oleksandr Tyshchenko
 <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang
 Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui
 <decui@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Eugenio =?UTF-8?B?UMOpcmV6?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen
 <jarkko@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Jan Kara
 <jack@suse.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej
 =?UTF-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>, Joel Stanley
 <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen
 <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, Bjorn
 Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, Sumit
 Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran
 <richardcochran@gmail.com>, David Woodhouse <dwmw2@infradead.org>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org,
 linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, linux-hyperv@vger.kernel.org,
 virtualization@lists.linux.dev, linux-sgx@vger.kernel.org,
 selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org,
 op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org,
 linux-mm@kvack.org
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
Message-Id: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <axAEv-44Uw5tOsBE@gremlin>
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
	<20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
	<CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
	<axAEv-44Uw5tOsBE@gremlin>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3409D2000D
X-Stat-Signature: xskqbusjb6n9ssmdxiyahopznsa3rc91
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796230054-985471
X-HE-Meta: U2FsdGVkX18BAePnnEni3xVwKAzMNUFaj/StSX0HoGC75PValJDQ0alY0bcrfn7Ukuu/LqRFMvFxJVbi0+8NRn/NUK07ykSYDxZHTt/RxnrTm5Mlf4p0thWO3ExIpRQUPcqgoDduWFiGKPRBpU5DyxLUh8rvr5idVQjrkeWXGS6FygpFL2he41Dv43gkElhJhdbPY5yH1hGz+I4RXU39BNU90DZDfggasoIab7T8lHkDvV9JdtTcoiJFGFVr4iX7XxCmnBiRkEb8iIQ1iI4/DDG6ztbtXOwRurMkY1wbW+z7wylWw9ELDYA7dacy0z3xR1l7a3gj2GWuvIddswkWRvxPylqDnW1tSvriddOYmn1TTvau7yzppOxx9B6rWwVqsD6R03CvcTjLyx+fRQUjbzOAeIhhu2bcOdbno9UilPxOdkk3+PNjb88SQVsQAfUZ/zgppCD1uy9sLVFX1MVLBWghJ+xIlfd8Zh6ybBwUL4O4I1alPWt27MTB9F6boiSqox4M6qhJbqF4x4AQ+BtdU9TnWDhvHWd5g5+pkexBaRRT0TLvo+olGU+wpZsiwik0bfo0KE2Q8aRYUwYG+++q7RpePbx/M7J7OZPF1+mpJkSM0ju1O86ZFqAy/GWCEohi+mkrp1rQl5sRa7I8xMIRVDYdP5qpCkCN3mxsfcAA6GL/jduYkgT/2PzdG0rnKyQ4wno9V+LoP+19Xhyb3I8YAvNnEFqyqYmUJH63lxHQRp+aIID2yBA+VE9vOQmTrffVRmAAacmxb+0gvkktLu9+UcHK0bDJe8R2uFhdsjDD7x2VPLxVInx3ocpxiUZlMmU0ERASC/ZNTA61m3qRPrbM2ZRCSnUPPZ0xTZgHbBbT7n4a5232/pQ2izKBX1SpB9L0E0J/5wE2FqtVPdEZXbhP+YNfz+tGH7ax1kcJrvLf/P8lcb6ZLL94/unA5AoXAyTdHDS7iAypMOb6oHi1g9E
 csdhERu4
 s4xqo5Z/T/xFOfQ2jYfzIiKM6+lfMkGV4dPZszt7CNPa0bdlg1I0DfXLM2PRr2GsqPiGNcMEcFeWaasozIRM4VNEwwC2eU02zn5oplljzY/yUgV0B1wpXSdn0cUUjrbN9kYoeYOQSZisadSYpJ0jKnxOoMi312xZvN4JfEpbdfKsgXtWqYqFlUZCuP8RsuCJYuPI8gW+OqSK7cdqnr7PoiNQtAeiNergrf6SGgDGmwkj998um/kO4dmRyyHimlTr/ffwt96F8z9C0/rKhvU9QGo1cox0jIK/NNZ8uoDXdpmbIagGlE67XowHDqyQDPOblcp6ZCoW4q917efZile1MNr9yXOjxeH/2tgQJlHxRyHgd+x7heeTZjkrjzNS7loyhoN3i1oGKNs0OiXHrbgRiqx31c/hEtdtPYrK3AF5WsV9ieWb1m10FPMIiM7DuisOffTGFxxGtWNqTBsUoe5IskKrW7Z1LD5nCU5HP2Npcixa9V1xttS3VgUZIMDEHv0IXc5hYkO3ip9KcGAHPaIYYxRtAYxipih6JqFJpqxFOe4/f4xq1cMFU81BjUBNG01R4biNXjzBvlZYh73oy2ogaqUh93UE2Ik1DuEMh8LB0inMrd/lQO45bxM4fzQ3seuwbeecr5yI1c5jtob/F2p+1bhrLzl8tC/3MDWr4y3gtk7tgsKYptUJRS8RsQAUdG1cP5oji
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > On Tue, Nov 24, 2026 at 9:04 AM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> > >
> > > Move from the deprecated mmap hook to the new mmap_prepare hook for the
> > > policy and status files.
> > >
> > > The policy file only sets VMA flags and operations. The status file remaps
> > > a single page, so use the PFN remap mmap action to do so.
> > >
> > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > ---
> > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > >  1 file changed, 11 insertions(+), 13 deletions(-)
> >
> > Similar to the vma_flags_t patch, I didn't see this get picked up so I
> > just merged it into the selinux/dev branch.  If you are merging this
> > via another route let me know so I can drop it.
> 
> Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop it so
> you can keep this in your tree?
> 
> Andrew?

Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
merged into selinux/dev".

- assumes that the patches weren't dependent on other things in that
  series

- assumes that Paul doesn't lose the patch ;) Not a very trusting
  soul, sorry.

Traditionally when this happens I hang on to the mm.git copy until broonie
says "duplicate!", just to make sure it's safe.  I'll come up with a
less disruptive way of doing this check-it-didnt-get-lost thing.

