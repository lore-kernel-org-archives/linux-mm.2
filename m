Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C16CA606A687
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdY3eksD
Received: by kanga.kvack.org (Postfix)
	id CC1C36B05CD; Mon,  7 Dec 2026 10:07:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C73466B05CE; Mon,  7 Dec 2026 10:07:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB06C6B05CF; Mon,  7 Dec 2026 10:07:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9C0376B05CD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:07:31 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4BB8080A05
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:07:30 +0000 (UTC)
X-FDA: 85517515860.25.CBFAEB8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 85595180009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:07:28 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GdY3eksD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656048;
	b=VbLPzBg7LmIJq+yY+6/XlsXHVX3hzoIpkWia0qAJpu4k9G1MbIst5pmblkwPwjm6JPskzL
	LymgFrAPOannnVmu3BM3ukjbgL52S9qOhZRWjW9WT+wCJf1sgRxeOrLLGx2s/X0ifGC9t/
	F7jMYXC8ohOUhs1H+kUItGdfooVf++k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+g4DY11IPdkGx+wb9a33qX98eVdWFJXbXtWadGV4/EM=;
	b=kuIsOWQ2fTvJ7rSEx6xPzwQWyPJcsaSNkGnVtl53NVpCummb0dY2eTYJilUYQR0ZG4Iw+h
	TsHfc5G2aY1jSP3FMm5VIX05LdClIBtZbyRkOQqJc7yIs5SKrQ1GNoCytuZdx18wK96Hba
	UeV+HAQmxrDajVkfYWZnFFt4sYFd+Gg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GdY3eksD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC19542385;
	Mon,  7 Dec 2026 15:07:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044DC1F00A11;
	Mon,  7 Dec 2026 15:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656047;
	bh=+g4DY11IPdkGx+wb9a33qX98eVdWFJXbXtWadGV4/EM=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=GdY3eksDPAsW2/s7lmTC8S0WjUV+UVH7bUo7GrjytU8YyEJ9yFuc3v23Y031p4m0E
	 wOPpazI44a8WbBGLhWyNaAqmdJ1U8FA81maELnhDjiw3b0WGoZljhTwWC6PpGmThyN
	 ghE7jdNwolc8pTwqIanve3IhVXNCD18uAf4zcvanuP1Ap/C+aQxdMBjPn6Gm1n6C8d
	 YFWaGnQl34Yg2RSm1ATzsONpaeo+HYXY1sL39i04CjJY4WExKIQ6LHJH0MsCNz4j4H
	 8srzPbKJpIQNo6mMzy1tim0VY4NnFf13djQUs6WCeT216OeZ94dcUKJR+rlYzj5yBm
	 d1D4gvF/rf5rA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 16:07:17 +0100
Message-Id: <DNELET9VISOV.GUJMN7QUWBHX@kernel.org>
Subject: Re: [PATCH v5 3/4] rust: mm: add VmaRef::size() and VmaRef::pgoff()
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-4-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-4-xinmengs@nvidia.com>
X-Stat-Signature: w4xw6rmug3upqhzsushqfqgn7ss3m3td
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 85595180009
X-HE-Tag: 1796656048-367903
X-HE-Meta: U2FsdGVkX1/DTGR47lNzc+TZ44VnCPc3hC52gY2s8kva3vV9V0TBVcqjS8P9+SIDndn3A37I7MoksFD+LE00yL+EoHbKImEyRLGna63R0rA/i0T/qjXvvXXTGRh65rL/953Yo7bOVzcFfkqMAPvc9kTncLS5dyWIuz2ZO7vx426oLaF5G5fefieUDT4GM2jwd3u7UcP4OfjRwbTvX+FDV9IGofGgak+R46Gy3WL313+o/1hqdGv+LLJ9l++UwQWPnmmE/j5i4Se9eppqqSzDH0xatUmJBmJDNFqRHHDfoUenBLqGSlMykJ5Vtl9w0GQqiHR0a5JxqgzV4xM0rh5EhkbNpalipYmGIaHLR/QiHXR1p8p2v+csO0oKNRxgP95XS+dUZ2t+9P/VrnDnruy0UBlcvlRFUE2BkEMlBaxLem/1q0LGanF0osDkG7pOucMEjoaJSnUciCYP1w5pl5m+cp6YBbYd7WfysJOFAsxhIqmpsByuJnXJIozc2KAW0H874JvWMLAUHaQZUHYI1FsRMc1ZTL91FxW+pY4Epyqq+8/TOHRKhhYTfq6DWsCOPlMeLEFXuNJWjUvSTRCTMFfFwYoRe19rQg9cyYpU0nXBWeVzoXe01TycyH/B+tA5pL1yZKI7N42EPFw7fDlW1wcvY1vzeb4CJckjQAZYp2lOGGBIqerec+g5M8oUw2MiB+3QqaUIRYus/ciKO90Jq63K4uqIekRmbzuIU08kV8kc3clkg2eJajxOxg/1P3xGVKi4IupC0GSd7g9PjTftxbLStPOe5BwoGtf00gshQZeiE1HyKAc+2FgS/UzZ6gu1JiEArIb14HIGBGyzdGpLmqipD/EXkjAB2GWdu1EyP7Iz4cFxX/bOB1JuV7BjMnbEFOzSldsEQk+Mq4zevxQ0YU9h76JYaVkl0CyFclRrk/0spgjEP7VjNLZ2TnCg9yeUlt8ZtFR1R0SbZcPyMRe/TOZ
 YfkL4v4e
 B/rZ9+3mKsNSGXD1juDRqVniYZ6sD7wpmkyfHPkhKKuPLX0J3z3U7PNlcMLXID1MGXqHXdyXh/Q2so/gXyoLBuX8d1XVmhq4ha2XEgTN1v1TqNtVpM4ANNsMvAFzKnN9ARlccvxMQie2eMhO/z3W+na/YPSst4REKV+gOde0+rV++wYMnx5wwabvnrOv35OPhebespvMfAHRFDXw2M8pcxdKrusIzkbI8j9oEbVT2X0Oh4g0SR18xysoEDxQ3vO+73YRdCGC2YiOJHHKcAhg/OqYUYEeViyWgQDJRckvMjnDfIlDwd8IVAds4e0mnleZoaAPWLXDLbSuqElHSPN8UG6rV2ScSexF6lTKjS1EZnenrAsirVd15qHbEBjQI4RU0q9cP6oT1Ff4Z0pbVTl1nafhsZDZpEpCkVRrsi/CdMAcICjVJXcLP3bPqP7LZFiHgHGqltyAZM0aX/BD8Yot/zECpgWxA9hiGU+7U+Jo79DOIqrT6xJb8rgJJ79WtfcH5QSPmaQmXkCIcImqX/Bf2ML6nf5wjUGCzXDAuCRdo1KTAgfpETH+ibAhGG53puwbN944fBZGXK+8+atwH6IJkfLY21rGJADpmJ6L6ljNzISj0j/y0gGVP4cPtqSVGib0vKMiCqHlrCzmX/JzIPHQoM+ChQ6NyffVIMjHbLACJ+ke5Hm4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
> The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
> lengths for mapping bounds checks. Keeping these queries on VmaRef
> confines unsafe field access to the MM abstraction and avoids repeated
> length calculations in callers.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Acked-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Reviewed-by: Danilo Krummrich <dakr@kernel.org>

