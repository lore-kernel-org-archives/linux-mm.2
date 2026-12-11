Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAB8C606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eV8hmWlB
Received: by kanga.kvack.org (Postfix)
	id A6C5D6B05B0; Thu, 10 Dec 2026 20:13:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1CE96B05B1; Thu, 10 Dec 2026 20:13:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 932636B05B2; Thu, 10 Dec 2026 20:13:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 77EBB6B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:13:47 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CFB5FC08E5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:13:46 +0000 (UTC)
X-FDA: 85529930052.27.1F8DC0F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id A98DD180010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:13:43 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eV8hmWlB;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796951623;
	b=VzTVdyakKrjhmllfAcKQMndcz1GZ6AsqAQdx55zyOJc7DnJvBTDi51apt1vuqGgPYUHHjE
	/j0MO6RRJD61GKnHUWuGj7Sf0e+XmwNCL+R17aMvNUdpyKQrD0IfvstL62D7YU+tbC3wXs
	HiZOzlUgzcPB7C7ZlKlOBVJFwj4139c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796951623;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xn5G/YWnT5X5ocBWoySZO0BDkRql/nWUsF46G3GBCyo=;
	b=4mwwRfI4IRcvrL9uudsHgzIGHTjgq3z+mkPNoDsW8QegTJCsZjVW1HnE341LRTl7Co0bQ2
	xEoRLRkXx1ILd4d34VWrWIWzRiikGpol+jbw/cGrMW7X/Aenah4qg+9oMTDolkpwyq4qUO
	jqDPWQGGJI93XUqunnuoPOuSzClZFZo=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eV8hmWlB;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1930960E33;
	Fri, 11 Dec 2026 01:13:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FFE71F0093B;
	Fri, 11 Dec 2026 01:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951622;
	bh=xn5G/YWnT5X5ocBWoySZO0BDkRql/nWUsF46G3GBCyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eV8hmWlBOFm5n08DFntRdOMjGX/sJogBRir3jjUvyjAmBHDYicMggTSRUG7J2mcbo
	 EpmhUia501LNyhjzc0VDCntaOxvsyw6FP8Oy8TuKOZeqf8J32mRJDLrxQASbyuoaO0
	 f8F2kUKoAGAQvYwLERp8M9LNbFMaW2ukYqRt8u0i03prjX/LLHX/wAqOYjL+ivYfPy
	 Op4Eg27wX0mpO1H3w6orsfpWsIJkInzSUUc8ShdY+LxZa911PbHxdxpwrhLoSdYBR1
	 kigUcmzjnF+K83Erjrd7DM6W70mV8c7tbBQwTo12ib4Tc33djfBGdqecnM5j7WKO4s
	 5DtuuVoygPd0A==
Date: Fri, 11 Dec 2026 01:13:40 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in
 kvrealloc()
Message-ID: <axtM4l7aYKZ3sLS5@minisforum>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A98DD180010
X-Rspam-User:
X-Stat-Signature: prjmhaencfgcazarzo1975idyyza85eh
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796951623-989517
X-HE-Meta: U2FsdGVkX18WX6bbei7Kj31hM75E+Ls0Ovoxo6/WTv3KFtxJ9gQmDpeQO6AY6X1Hglk+3xhYraJtEUjj1HotnKJGOYO3KVJK5WbrX7+gGTvPclh/vSo+Fc2tcHnEJiYgJfQug+Q5oaITU/EADZo1eQshbkTujyM/KZPZ3jOO+aMN16sV66TzMmZ5lf7EnaTSmrBGxudgXmK/2FDMCjTf09DG54coUdcQ3fiDMs4H035nv9VNVfkYOPiGS5dpbrsCuq9ce6tioInrZ82tHQuJiZx3rJr3vVETaL0J7qtAq9LjDW+ZdY9H/ZJ6YVfb5aRutz3eOiqWh6wXsUfd4ha6CoMmGpIB1e1eFk4IABZ5YG1m14OrZMmJWm+2wdzPc09ymwv09q1/YOjR1vNRcl7PnyTL2Txoe9b0jzMxWPP5/cyjCzxyT4r2LrgdA9CUs3jfsBXS3J8O9jyxzkQsHyHNX0abXR2+4jRgOxh7ajSzEbVwgHdLu0og6u76U22FsJ99RMzNYo8ke6RnY5yd/DR4v9kB6jxcJN4lKkrU3EMWsIG5VXJVGwgffPS1wkE9exoZMrfBIpWxGq7rwF8VFiiTq9+wEI5QGHQ7EI/EggKAc6Jms9vVewviiTkYumOZKa6vHjK2cH5tcNVwBFankyTxS9DzPh/S7BogLcGcseHyD/jKtdgRkZ1PmPx6iu6Bq/xZvXu8/X5G2XfghZN0zrsMx0sd37KQjV+vmulLx0/Tf4uO2+op22aBqZSS1Y+8Cl88gxHk3a+ZJ5AmAOhdhRgfB3RSyYokBjIhF3qsGYFhvLTjcoz6ujiOtugqAe3fWglRJs0HSVLu+vzagFaNxE7f7f5KFzhaNm6et1S4maXeARorLdEQqDSLUvAWJ1PvzJAq3CFppJiK8aks1dcWKh6uffqLLWs1Xk506G9o42AeJAZ8IHTKscjEYfnq62DrErK3cCcD0JpCz4NKVkNGTjy
 inNhtux9
 cFpjGlqUigtQEDnoCss6G4niJAtUv0eagx46/MmKpzp2MpjNaqgUS5wNKhMd5Lsp2lC4oYvTKh43k72LiokKQcyDbn050EYF36JXo7H419vXCWqY9K1FSePREP7GhsO4p0hwcLD31a3DH7CtKVsNX2GTQqCPs1AXsJaEGv8iGNtoO1afbbkdV7nmTd/eCDTL9j/76nbgXzmPIt3sEyZvxXjBSMo/p5AqFSMl9J//7twR0vDa8T7ALnpfqkkx3l6gfS4BEHjPvaVGcY7cgGvW4pCf2HE3s747N9LzmcLbOWUgwWUk2j5GyC+hDLO9R4kmY5x6Yu6MEzrmuL4lxBMtBcM7aTPmuh8fBFYI42axX2Lx1xws+/W70Pr3tSw2FblqYdJGeajE6OZAOvNjAqaC2emGaJlgd4aSE2g3NRvYr8+ymde1izc2hCCulTvKWpovdHqDrQGIeFFMUBs2dt1rQcicnQMIOFdzbM4ejwLNGc6qjCqL0RWtqdcWaAqMOjRl4/if2y6i+VTqN7pc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 01:58:10AM +0900, Sang-Heon Jeon wrote:
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> So factor out realloc_orig_size() from __do_krealloc() and use it in
> kvrealloc(). Since realloc_orig_size() returns the size of big kmalloc
> objects, remove the zero handling of orig_size as well.
> 
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Suggested-by: Harry Yoo <harry@kernel.org>
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> ---

We should probably pick this up as part of PR for 7.5-rc1.
(unlike other patches that are less urgent).

Hmm, apparently my suggestion led to quite an intrusive patch to be
backported :) Sorry.

v1 looks more appropriate for backporting.

I need more thoughts on how to refactor this and improve readability,
but let's fix the bug first.

I'll review v1 of this and either pick it up or adjust :)

Thank you and sorry for the noise!

-- 
Cheers,
Harry / Hyeonggon

