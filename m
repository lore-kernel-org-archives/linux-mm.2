Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D6DE606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnLceh5Q
Received: by kanga.kvack.org (Postfix)
	id 803326B00EF; Fri,  4 Dec 2026 18:29:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B3236B05B1; Fri,  4 Dec 2026 18:29:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C8546B05B3; Fri,  4 Dec 2026 18:29:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4CAD76B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:29:10 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D25BAA064C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:29:09 +0000 (UTC)
X-FDA: 85507893618.01.9B8E7F0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5208BC0002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:29:08 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cnLceh5Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796426948;
	b=0HgXkStOaDQ0EFZUQipOiCSwEswT4/Jfy31xBLcU0fp060z/HAVTG2M5Duvx3oCb7kmpaN
	efXmOEuXm8nKfn3qRsM/6yAVbElw9nO3NGUTS4Y/C3F4cVpDpc9ERLXWxxnSWOUxHLYy8g
	oEIvP521TtrCavQjBeOlkRtPUOU7I9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796426948;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jKc8XMPTflGTD9CBXxANX+mo3DPURxZd3c6BGfeJA64=;
	b=5RSSonzQyKyIXOuxvxuJ2ahJvmLCih705M5ywdhocHpqL7CAlp7xtrChqQPb8+ooOvHNem
	0NZKyn6lrdYwr7lNs1llEUv4wsd8SoBImWuk01hZhhfC+V6QujXfERhenre8POj38VJHxp
	zpPEjILyH9aSbKsxeUQkOQ1KsPqz3AY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cnLceh5Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A010960112;
	Fri,  4 Dec 2026 23:29:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED331F00936;
	Fri,  4 Dec 2026 23:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796426947;
	bh=jKc8XMPTflGTD9CBXxANX+mo3DPURxZd3c6BGfeJA64=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=cnLceh5Q7C0X68PxEPZc21lR8AwfGkYEI2SKeY4/tceAO0E+813t80xJPQ0LXoCC6
	 RJgamqifv6iV9twiPvccHNm/GDUoUbNcrtk2rVYxvgIIo96iNyWrV8W/wMvbpscPx+
	 MDHSJLcoVQqZO+fnZrLivNnLFnu8AaGtmTzjo3KH1rcvc0I6T73O4AWGOd1PJh7VGo
	 8fy/JFjQpLczemVoN8W7NB6p69hx9FSvMo52x0RFFKBTc8CrqJEjQCTaT3URhIMr3R
	 P0lyTSFsiCmqO7C4dPY9Ll3YLYBiKvdgAMRIfSL2g/pJ19T7RPqsCjj2I6GjLZhfV9
	 o6EUKVl276wjw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 00:28:56 +0100
Message-Id: <DNCC79MFJ5XJ.1SSP2B0CI7AYK@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v5 2/2] vfio/nova-vgpu: add the Rust VFIO variant driver
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>, <jgg@nvidia.com>,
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
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Manish Honap"
 <mhonap@nvidia.com>
To: "Alex Williamson" <alex@shazbot.org>
References: <20261204144900.286240-1-xinmengs@nvidia.com>
 <20261204144900.286240-3-xinmengs@nvidia.com>
 <20261204161200.59447621@shazbot.org>
In-Reply-To: <20261204161200.59447621@shazbot.org>
X-Stat-Signature: hfmqkcpccwo1o49bto7sr3r4irny6nzw
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5208BC0002
X-HE-Tag: 1796426948-513756
X-HE-Meta: U2FsdGVkX18rxhIH9j64pOO54pBwKqTY9/+mVsNYokHNrwqP48KbGl1i4du9nF5CUds6KHBRIg6qZjoWb1+D1iH5X3CTawhKzbUq/bSyT3XOrCk5pHpxeL/H8DDIcUJ5VeBiroI/xph7JEyphh+UkqeQiqKHPJRivIqdYPQlSfJkFGHFqqXD2NlyMO6ENJJgGLmJMVy+7/eSJBK40H/GNxQagIAFC0Cx1YyeZ65qU0SK4fE3gqHi0y0EhRGgB8pKkAIsezHUVqbpY2ieELTxSsRK+vQQfj6z7hJSsY6mba5i+dIQMeBHj1A0TMtTK7AU1jzfoVUNIQ0CagIsop7iacJwY1FJldbv872TAn3ZHYKGfBYqeYUsuQH7AAnO24tgl1hOGoW4v8Vbpp9QpFj+pqV+9qwoYOnbZWwweEKYjJVVKoI83oRBzJvQx5cNi6oBjGeyXXl78TR/UMbcC1SPq815Y4LmY/0ryIjgV5J1JGSg8qyPt8bSpBZ5JsTTgBERyeWVGq7jEsqNzWSSeFB9H2bJaJBItCmnLhBsP3ShFxu0rbdkWWMA/02abKQCOZFX+09gWYbL/FPhCX+biLzTA0fF0jpchn/X3IwADNR8NauPlWi9FzkgVbhBzX/shi8empSpD8GtMVVaV33TRuJaxr+GzYqkfda70dsGU9SzauD12FiFaf9HIBiaOB1Df12zSGew4p2nENecWbLIkHEiCBH0xZtKrKJ6316YQeUIUx8jPCK9l+WGObuVO5UcQ3fsQ27SW22Y9n+yK3utpUjdnd4HAV90gixQtbwz0QZId9tAMIzazBLBHZHRT6S1EzUWg/vrfuZo1j7MoI7e6N0w0/+IpgVqilftiELVdUk24Ud026lfY2Z+bJo7C+jnXpRM7CByqn3S5mBpZZWK6dmQtxpkJ0UahSamTc1abcSQt2z4o17w98TkJep/WkAN7Hu6686mFgYHBIkxFoiaMsO
 eEiXygl3
 xBoHVPUr22UfbzKjYtIyhJth70jqN2sY/n9d35ciQs7qSEs01XkFSPUTUeenV9zEZqB21eCYaBuOEG8U+goEdLd+jSlQLIDqeuRyEKbQTMuKMPY0tcV4a1etj7hnnlLsVwp4GRcaQlPGmXzS8ea/saDf83cbnYGp6asC6FQNu57wZquEvS4dRJ00ywpxscbWVD9Zkv1f3bpqXJId+ifEq5LcGc6/iD+knU4RUo5oSpkBZmhwKDZ6vyxJfzqBIOHpszvw8peTfbrWUdBKYVs3sLQghwc7XHI3vAFgvFLT6Xms133+d3Qz8f+r9FXEYmpQ2D0CSviN4m6gxH/tgsl0WaPAQZC0sIeWV2cg7FmzBY0tZ7yXCkMqBsgvIIW1AlVrQl5KxPfW0V/GVQc5wQJOrD+vueuiLna4O624zhWK1XjARkI2UpWLLfDo7W5l0zn8eRlIpMrBNcBgFinvev0UwZdgKjodUJZL+QZKrcoAA4Q8Y77Lz5JBlfqjf1bS4mUCL+r9Sm0+HJjfIfXValclguHu7iSPGu8GHJb/nyKHSsW4wDLVDXY72PzWboHEmGkv/AS0JKr4THb7TYOU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 5, 2026 at 12:12 AM CET, Alex Williamson wrote:
> Why do we require VFIO_PCI_CORE is builtin?  This is not really an
> acceptable requirement.

This requirement does not come from the driver, but from the VFIO Rust core
code. It is an existing build system limitation that exists for all subsyst=
ems
that have Rust code in the kernel.

> Note Uwe's series[2].  If this makes v7.5, there will need to be some
> post integration work to add support_driver_override during the rc
> cycle.

Indeed, this is on my radar; I already have a corresponding PCI patch prepa=
red
for this.

Thanks,
Danilo

