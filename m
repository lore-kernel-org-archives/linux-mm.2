Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C221F606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 14:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTwF7vN2
Received: by kanga.kvack.org (Postfix)
	id E279C6B05B1; Thu, 31 Dec 2026 09:11:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC05C6B05B2; Thu, 31 Dec 2026 09:11:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFCDF6B05B3; Thu, 31 Dec 2026 09:11:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B7EEE6B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 09:11:29 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 31B6B14029C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:11:28 +0000 (UTC)
X-FDA: 85604465856.08.D1C0EB3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 97D92A0003
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:11:26 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HTwF7vN2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of robh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=robh@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798726286;
	b=XuQ2dcfnpBA+tu023Rr/synWm0gWCmteSwAiOIREKTDg1KzM6wLloSdZvjSZ+0JdqDWQlN
	wY+1vwZH7P0VtNnumzx+bTUEGAB8pEnZGeX57h2KMtXEvU0Qd7n/Nr0jXrpwlfv78izci6
	q0PVAlLGkLPCZP+mWlxFtPy5AhhG9a8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798726286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZdTtHUpN9quyTgVCV/ILQip6yAswnCAn4DKQ1yjnFOY=;
	b=Wbl/Nbt108B1YOP3pRtEEq/JgFPPH/MQk5A58u3xEMUkoYb+VrB6Y2CGpkShuaxRgrybLF
	WWc4Cx/CdbfMaL5fvofXVrHvcCFbc9VuuqzN0auMlZXW5JUh/81SY6DaQXryKf/BxDaeRe
	s6KN9dqRACnBd8TvY2GNJFMQIAM2jyY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HTwF7vN2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of robh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=robh@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4CEC860D5F;
	Thu, 31 Dec 2026 14:11:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC8E1F000DA;
	Thu, 31 Dec 2026 14:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726285;
	bh=ZdTtHUpN9quyTgVCV/ILQip6yAswnCAn4DKQ1yjnFOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HTwF7vN2WinVZ03z9Wc3ery4QPqwW2GBF3edA1SrDxtWYO/tST1BmjZuyirCd5mHs
	 79LRg80Zo7JoHVykyCVeUGPl3QboN8eWWHSMfwszb5z8p6dXSrESh1IGU/dopUd7Yx
	 1qpOusjhlw7Yio3+C04LMde0YMapMX/ArTUEbVY4Y2aEWmBcFCpxxhmXp5bUvm1fCM
	 QUqZt9qfUtdPBZyz+uZ7B5jVvHVNdHiKA9u5XFIpipeKEspr86OzaA6Wk8KdJd1lci
	 3zJgtN9zjZ28jVfGCmODWPB8+nixSDPUpK/VY33hFPS1zKH915d+9BQBAQAWENUxuk
	 P9obHXMPSaO9g==
Date: Thu, 31 Dec 2026 08:11:19 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: saravanak@kernel.org, akpm@linux-foundation.org, rppt@kernel.org,
	devicetree@vger.kernel.org, linux-mm@kvack.org, pratyush@kernel.org,
	liveupdate@lists.linux.dev, graf@amazon.com,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
Message-ID: <179872627904.370765.14453330656405972955.robh@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>
X-Stat-Signature: s7dsg1fumak5gcg8695z9n1ut8n1qpmr
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 97D92A0003
X-Rspamd-Server: rspam07
X-HE-Tag: 1798726286-155424
X-HE-Meta: U2FsdGVkX19si08ACF1YDmlHeJDhxBnLKXX9O81bNa9+/MMeJXLHVtITgaySOzTNM7DmRDI0TwP/hB8tqY7wcKlIwPBR0n0ln6napVCwm0qQgDsAkZBQdjz1+vjiyJO2S8P+I+/AJA731VS1np1ElA4N80UQRxc4yXqmzcO1j5W+lzMWCz1gDRus5oJ7vd7YdJKQCUkqUhOrH+1GaP6sS4iCmXiWouaM/9dkhG2wPiOhUPf7V/BcC2e5W18zSaK9TH4nh9FgfRkOAJUvt3d/X+Wb0JDo6saKMnoWm0GXOddR8pSFgbIAA8pM7pF6v961M8zLFFBtDCQ9om1nb/yRSK5syFZ3R3PXznh/hGWCe4O+qCk2TsMdAHrDVnf2koqbGEf4EWRh1GTcHUruKGRIWXP1MCBbHQntuBA2A+RcxIBkg8RI6sFJcI4GKAAbaEeuhS+ABrD+l01j+9qCPZjY4CvT8mctswF4lQ8Cu9dJPrHE9+hwDzCGzx2QGsjqAn+cXKVJ2IIK6C045nGH5kfCJ+gHTG8ZV/VDKHxz2+huzFw3fyN3a0EyDMhIYFgBYlTG6GfK3T0n+qdf8SxRG5ob63h2NyArDdId7A/0vXLXtDliHcVzLTeNMKsIb9wC+rHL90BQPmp8SHiKDNtGaJy0rHwfqKWbCZO09JdZjnZ9BM+CvAo3K/Q6dDgJx1O+2hrX8XDRnDR/s3qrelYx4rK2eK0E972+lnW9lsGyPmnaApGN8EVd3hbInH9nYffQkPrF4Grjbg4g1G4adHuCD+skPOd3bRppg7yqxuXAvcUlqdV4a8U9+J5OW4dxXhz1LD2Qf4+6Fm2CHB7+3muJE5lS8EZalcdpIJJv4xg3e5qEKfL4obzuG+zCzaC//oedt1P4iaGB0tyE7Bppq5FIWiDSJIGJbSJ2Whg9DgoekO9T8keHZecqpHDe/ldqE/+mCGUhoIIuC0d6c7NQqwuMudu
 mLZCnCy7
 AzJZkbPGua15RfkgwJEfLhZ+CLle5UqfYdxlYfxHp1mIyTNezvIgcFEfi5/A67vgJ0J8vbmqnHrlNKXbJ4Cp733CV+kpS/HgWf6+SJfDurmk+JcadmhbhDaTv2lEarUHJUa2BR7rrKZi+xn1R1qbj6TiX65ExvYKjUaa1emcKFNxoKC8kAn3R2ip8NU1x+EwV/+GU929q4GQWoa3QeeEXQkrR2M7qZQR3kMef/22TzvJgmr+YnyBdAc7K4O9g9qhrt6RfYKQCDUxPRrN0Xma3d5WSZ9dEnx//hkVgLJkheTeoaj1mUl2EndC2ZKKcluw6GCl73v5pGKfuHUEV6jleuBv6Dv4LQwYzookeZfkxNcEZ6CxidMLZHgAfc9N1IHvEipWsRw4ZAaDU0S71BTmhXZTccYRHEfTACuLa1rWHZ4uloFzJUqC3CSlxP3nUoUKYOpqYnSUOxmup2v5nwwulbgpnloEvKS52FnPeuqmv2bx+Psr+8Po0pqlBBOrC3ZlxEuDW6jk3G3xFqHqkeGmyE02sIdrzSymWwnYD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 30 Dec 2026 13:53:25 -0500, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  drivers/of/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


