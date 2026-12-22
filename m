Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C6D4606A339
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 18:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ24vmRQ
Received: by kanga.kvack.org (Postfix)
	id 2AEAA6B05B0; Tue, 22 Dec 2026 13:31:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 260356B05B1; Tue, 22 Dec 2026 13:31:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1771E6B05B2; Tue, 22 Dec 2026 13:31:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E68176B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:31:10 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4469DA03EB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:31:10 +0000 (UTC)
X-FDA: 85572461100.14.41BE4D0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 900D6100013
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:31:08 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EQ24vmRQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797964268;
	b=hhBq7sP/yATx4pDOmdIHyaOxb/AihH+WqgNFpd4Iml6dU+9M/S3Io/n+25BrW2cLn+uAUo
	PSQARnvEUlJ2jc2vXKSkBMjekw4TwsBCrl6t2Qn9EmETwgm20cGziNI/egz3iIUCJURx4i
	CmJiIo7rSN8hLEys1Wup+g2cUK2xUqc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797964268;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NBSp1NprXJEMKyP0+5a9ilqXyd7d+S+v1hiLwvIg+2E=;
	b=G8r1QM91GZ5J89wwiwhrZIYb+nGZQFTXNdYGNuYOL9u77Zwm4PwwTE6bsihk7/GoTNJ/hZ
	0v6bOnxSb/9TW+RzQINo1vi9BhWtrT9EnSE2jc94PdJtG/N2LGvXgEGDt+SULjqYHYnBf7
	+bNJyx7TR8UANdu/W6wzQUnFNfCE70A=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EQ24vmRQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7E8240B34;
	Tue, 22 Dec 2026 18:31:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7514E1F000D9;
	Tue, 22 Dec 2026 18:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797964266;
	bh=NBSp1NprXJEMKyP0+5a9ilqXyd7d+S+v1hiLwvIg+2E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EQ24vmRQylteIz0AlLOJKh9QFV1vHi2zTLzfSahdEHnV0en+BIEOtLc27KhmcKsD2
	 yPWJo8WPn1ijUhCuOxg8z24Ft4+vXk1mdzCUOmhYYBpa6lqJWX1Yj2qjeR909UMwUd
	 5tvPJvdzc7h5Zh6uoBB20hjy8Ul+3w0bPuFBmAvby+sHOi/HtyoE11RM6haXTjUc8T
	 5N8VJy3EwawWiOxFlE5bnL+h5n+KPHjg1aEgQvKH+G6+MO1C7NMFqNzRgRZ8A5ChHh
	 5CMIkKKX9/IStS5FDYTryJs1Wpear+hkvd3RgbD6obo6RDt4Dl5aZg4eRGQygllqPC
	 fa7/wf+VmYazg==
Date: Tue, 22 Dec 2026 08:31:05 -1000
Message-ID: <38dcb1b600ba6a85750fd605cb7fd048@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Chris Down <chris@chrisdown.name>, sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/8] cgroup: factor out cgroup_kn_break_active() and cgroup_kn_unbreak_active()
In-Reply-To: <20261220020240.1706607-6-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev> <20261220020240.1706607-6-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qw3yx7efjjicay5tgnzupsedppeomwhd
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 900D6100013
X-HE-Tag: 1797964268-688365
X-HE-Meta: U2FsdGVkX19z3ZfvwufxXc4uVh3NX+g7WFVKT4ch5M+6trYpVrt47XG3aNBBFOU9OufHSckYTVqvW46PIt2ye3qLY+xgbtHsvw8EQGqDXKV4hYlbxB9obTaF+7Y8dmRTIqEtBzX7mb7hHvKHD7HK44PLThPC7FRjVJz7bdRaIxy8zVgXMajVYLLc7pankxaqNK8JMo+x3ZhUMkAdYQleH+v9wjg+RO7YUsK11JGZVXc86FA4Usp7DnA22bseD/6181PWzFYy1j+ETkTljrpI6knowSAQvM+mz05vTrGYA+TPzKQshivcPVWrdJKdaOlFxrauc114ZfnQf5ZadJCH0AgL5x5jGnDgRqj/BLTLi7lYM7NA9Ztu+VS+TE5/mEcuxB+g2DaFKS9vnc+KYyfpFYiIAKCj91PrFW9WoZQ+slQA63rm7y/pJw/OvMgPeZZsAr6yIQieC9n6ogrpDNNdo8pyl28AWNgivcbCVWT+m83fC+KRqM/j9ro41JHRTp/ZeE8kGQQrMSjcijApkfgtiIMO4Wdopoj1Jl4QkpD/ZAnRhOu/n8tOZ7IRYnq2P0Ro1wOvj6FlzO2qcgVxsrEmDFQRzUiw2sYf0MDr1xzVpI9SqXbzWpQiwDJprxSWS+qW/ZhiAOKaKNY6l+mOuk/dF0m6OyS3StMdfwtAL/Zky64fi2zqxjufP1crgRD9hQMKBUnRUy1kFgreLZbKG2rhBXk8DIs6h9b7w3WtzmfIFtolha7CGGGmlF1aMGJrZlBj44N4fHotfvMFRuwV5Uglcss6V56KC4VftcXjUO89bR2DQwGX+4pAMz/UuotGR/YPenmEksRttNHUcbFPUGnzAuVL2tXv00e8abARFxrSPeehhUYlwINv1r5Fj+Tt4cFhKE7iIpeStJjzv9uwouXneL/U1v6VFxYTQIrnkq541LO8+DStr9Ne2L7ZzuT555tNzmW6D9z5f91uBEShIBd
 hmWHpmLm
 j77D2lhLoAr/z6MpUQzmR6P+wQ2Ed4eoXYVfU52rUDd8UecdUWIbRk7O5fAWZgyWul55aLHi6kac1s+USUObTjb9NgrM7RubLdL7Wvl0+cu6XkVzUIwANqSf/9r7YmX1PXg9V5uSIztaCaEu1GQztmSJxq2JRg/8NjyZeWRilvSqyWQHCiiPCuAtMazlwfLEGwNhm/njxRoJ0tPV8bGEJt68ulzNP0wQFrFPDORWtc9SqNZXxI6xhZF9k6jO0wrSJI+odHUGaOxijDMUQMddPpXbkXUiXx8ufU5qu4MMQZgSneHcQHYhmdk21BJOlLUAsIVFgMdDHx6zDln/HxbTmXzzEGxAJ2S4MBaBM4SSAcR0f/E55MQAeo5/fUWxbMwD5G1FFUwHDgvojTqBTVt/edgGEngsdr+igHq3k57/eew9l7jOmTSKUWpLTVBH6a7scLttan87E+bP01lVvOfAVCwkm0+YhaoRj6dlS8kJR6hwFxY+GstsBbwB/qJOIUJP4kTCVtK71/yOLXmZbSL+jJspRdA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied 1-3 to cgroup/for-7.5-fixes and 4-5 to cgroup/for-7.6.

Thanks.

--
tejun

