Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95B15606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 11:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKoFV+C0
Received: by kanga.kvack.org (Postfix)
	id 73F0B6B00EF; Tue, 29 Dec 2026 06:37:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F1276B05B0; Tue, 29 Dec 2026 06:37:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DE516B05B2; Tue, 29 Dec 2026 06:37:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3BC0A6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:37:41 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BE356A8627
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:37:40 +0000 (UTC)
X-FDA: 85596820680.12.2A5C1E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 320EA2000F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:37:39 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kKoFV+C0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798544259;
	b=hL8XIV7zdNoGa0WI5/ltGfPR9aazWzgjxGg+upLgB6/MDTazDudHHffzWaO6cY78ka2GwA
	wie6zFuPEv9a5pAw/NcKlAj5ieAzUvDKm4zVbrrerqVVn84mYffMsiJjzA8wMM58dff9my
	+McmDrZxJG1bfjFJHSeO31zxlwYKI7s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798544259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cxTGGq4Ul2cJArAV9jZYApqr2824v46b0lSxv69zD0w=;
	b=h4HW0ruV3oRFwtSS5NJTbeBOHlPTOjFBM8wWLO4rhY348YYckqjqrpJOUa2D02HFS7LBbq
	IiY1S9UNBtSylYqqVwxF68JKx74Bx7hWy01dJqY9fyv22fwOH4LI79jyE3ndyIx7UQi8Nx
	ATZKg+am94xLLng23UEImaw6XE6YWro=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kKoFV+C0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D63D1600F7;
	Tue, 29 Dec 2026 11:37:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298701F000D9;
	Tue, 29 Dec 2026 11:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544257;
	bh=cxTGGq4Ul2cJArAV9jZYApqr2824v46b0lSxv69zD0w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kKoFV+C0/S48NcX9lWsURuISN95x8UhMVjNjWL8qijq1IAFn6ximSrcah/9zclTU5
	 oMM3tSTklI6Y8MT/zBZIvGKxCOtBDlOm0XBaNx1qy9mPSIZgtbK9qWv5dpdw4qpemy
	 Atx7JJ10GDVueG72ri4AYTZjL2kd/6d/87J2SZbplUcLVERUopg/NjObybtcO/nxFj
	 3L+i7mXNSz9HYWr5g7CqSEDzpH6lA14LyVV7a7IvLWmHWHomIMQAA2369uzyyKNV3E
	 BbAxYU+gcHoexIRKUUGtdcwxjaW599QLktZ3K0c24KiyJj4z/rnRIP1zCUuZN8wRjQ
	 7+YN5FtFwMIxA==
Date: Tue, 29 Dec 2026 11:37:35 +0000
From: Harry Yoo <harry@kernel.org>
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Marco Elver <elver@google.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
	Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Subject: Re: [PATCH v5 05/10] mm/slub: use stack_depot_fetch_into() for owner
 tracking
Message-ID: <azObWr8sUOGGmieJ@kernel.org>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-6-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207133807.3175503-6-matt@readmodwrite.com>
X-Stat-Signature: 3oqpsqppebamtgho9r48zwub55ox6eje
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 320EA2000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1798544259-670117
X-HE-Meta: U2FsdGVkX1/vqUgFI5hVlzBjJMmFWEyK+VfHxap7AaC6GTGwv2id7VBu9b6KmwHr+jNaquwOLs/bjbrkrSpbuvtyMK8EP4rvgCVffyie1mNKsl0ufRddy4Db3GufT0tavU5FsI/cFVxrRK6tme979XcG4Rw6hhQbYi04OwUhX3O8umCf47K+J5cjVbnneTH+/A8QQMkr4Vl4H/t/k0I7B90+RFPoQGNyGXo39yUBbLdQLC1yoppNSJRayDn4c2WPo9o/NVphk74YQXdwBuovt9yooCv++D4BWfNHrAuoOgyvsOKFQj8aqafGUYClPGlGFeaulb4TWsP09uCtoB0pcRhDqi8eGzGS29KFFaCgTI0bYFo8w/N6ihK+hyxKSm6scff0wdtsSKs3xo9BsCI9jsXCoVRttSnn1TXMMvz8rWgBd6AdIosIA1UlFOJn889rWGe2gqmAuTUBsHtTZuchoIkmU6Jm/bfNIUDSfmAfUUhrgxER3MVE4fRlbTR54XUDi6n047F8o6u7wi43PB7SWpKiXsNub/hg1CA4UKUTVwwbaUt00e5l7z/838XFrhzBExFCHOU/VYsHCvm7vVYCB+wH4gbZz9KKd7PzxgOVVSyUaQpXQln8BFxEXXGoLBeyStVyFlP/Ce+/0t/Rx2McS/LQiMZ5V5FAGp/ZGyhPkasVIZV8sbBv81xemiptnzWr1WH0r0QZN4REZlw+OUou2U8o89gougyJX/u1EYBLjUYRYpiYvmg4KlZfNNY+aqZJnSMQlvYI+dtRw+K5FmAp+wWQrsjb4JewEPpE7bGLg2DRY7menwAKF0jE2bB4sLHUaVRoEzXu3hssjaj/CcOHFtxPYU3RT91VhCfaL2MTZ4NJxeOUoo/XwD72GDiJGtm9W7hZPInANO85bLKsK+ok0nvegtcn7Qoa1nKs2/FK1hvPxAmabRIntwENHF3rRG96hwWEksMstoqAx2tKVk7
 GWjS65C8
 OW3zKkRGKSHZ10kRiw7+8hv+xQuQLT0vKKWZfiAOBOhO8EhmYVuhbJJiR3R5eqnTO9tDuKyRDsK6DZbDNnkyIrKSQ3Yyh0zIVoiOsn6YYZtrB0K7W8ZTJvlNLJ+EcQVA2sM5F6emttAXRgunuPewkZjTE+fNQPRQAGdJmWJwpyjuPb3gcI3LWohPxWVlzWekly3tgJ4iqaHh9+pcKTAn2H3g0n68Qade3wS8/dgZtwa8JyvKKg+0DLYgiKnaP2W4/j4+Iyx4aWUC5nsk6PdKsgl/IAfne4KJq+OYBp2QbDDfVa2dCTbQr1gxFh4q3M+qk7jFWQL9Ui8sHh5IwiOwOteeHstdpLvwBCg2kdqwowbxeUY1mOIQGdpRlturHRTTi4wPy9mr4yz+k8nLhgNL1ykfNvjvO2CC468zYj48YU/ZR+TK8rEXyNx33lIvplPdyZ/i18iqkAHJ+PxwStkRqT+L4Xq2RcIh/U8PaxDkkOcfY1nqfPAiyaeB+WVB4lgYfzESiil91ysrtzXDlFkLOtHQ9HtLAI0zmaIqG75sjT5J3l/kyEWPF9cVt87wdz/5YJz84
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:38:02PM +0000, Matt Fleming wrote:
> From: Caleb Kan <ckan@cloudflare.com>
> 
> SLUB owner tracking stores allocation and free stacks as persistent stack
> depot handles. Compressed frames must be decompressed before use, so
> __kmem_obj_info() and the alloc_traces and free_traces debugfs files
> cannot use stack_depot_fetch().
> 
> Use stack_depot_fetch_into() with TRACK_ADDRS_COUNT-sized local arrays.
> This matches the save-side limit. Keep the existing KS_ADDRS_COUNT copy
> limit and debugfs formatting unchanged. Continue
> to copy or print no frames when the fetch returns zero.
> 
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> ---

Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

