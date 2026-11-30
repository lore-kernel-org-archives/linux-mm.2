Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A929606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbdTYqke
Received: by kanga.kvack.org (Postfix)
	id 819336B05BE; Mon, 30 Nov 2026 13:36:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F7EE6B05C0; Mon, 30 Nov 2026 13:36:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72F936B05BF; Mon, 30 Nov 2026 13:36:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F5A46B05BD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:36:24 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 19D7D1C4604
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:36:23 +0000 (UTC)
X-FDA: 85492640646.18.18C6513
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 4DEC710000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:36:21 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZbdTYqke;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796063781;
	b=Xtyao+JmucOTkAO+/jj+A/3zYA1eqWrlp0vAXAr9KyJSc2ir/Szw/jChDr4f5PrPnRT5oT
	f6OWy0Tvbjexc9pe2E/lbwmrmv7IK99jVfdY2GUcJocDFvv/hc8UhgbSXTctdGVWWPr8vE
	DrNIwzV9Yp1fIY7D/THNkAqWDbKZMDM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796063781;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bjmYAlebmO5iUBBXqJ12vLtaQRX0gXRY4tC+1TynHiE=;
	b=cMnV3AZ8Z9rzSVr2VkswQQydVd11TOX89oFau9WelLzsY49c4mLn4FpzpLQHdqh9XqK4iR
	C6Wh1ePGKKkypVdkhtafAkYHtr/LPpIdgqj2WXDDE+1t5oll5fx/7JI8GwWL8LlaaB7mDt
	Mk1E4j5bZ3MuJB1c4kKHnj5kVOmJBw4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZbdTYqke;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 85B7240B0C;
	Mon, 30 Nov 2026 18:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116F41F00896;
	Mon, 30 Nov 2026 18:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796063780;
	bh=bjmYAlebmO5iUBBXqJ12vLtaQRX0gXRY4tC+1TynHiE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZbdTYqkeAP6JMWJTY4TO02oCNlElZJ0tugelMsloA2/FBaWG4DdTSCMS7FhTFQQwE
	 msS1gY1WyYGvxHk5Gsz2ANCSv24j88F1nDGXNh6Lksm5rXwCmU5ggQOpYDopxRLANi
	 xphNUYqAnX8zVm8zXEQW4qeCOtP3vyUX1VNuls3QjqO/spsSQsWR+JoUlJuzbv8pd8
	 yqlIfoLcFKYvLuuRcxrhkuk6GtbYAzLRXoqS2JlGJrrcsmnLXHrKb/SzsIppuV9UH3
	 TwTrkijSkSsqjyc/gGx9hsd1oCFBSz+Lt8hkdDDucWWBTXEvroxzZtShaHokhObP2W
	 XDBHBXAUT31BA==
Message-ID: <sashiko-outbox-241835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] selftests/cgroup: test the frozen state of a cgroup
 with tasks and children
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261129183524.1052436-6-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
 <20261129183524.1052436-6-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 18:36:18 +0000
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 4DEC710000F
X-Stat-Signature: adur34kti71bzason8njtif6txp71yjh
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796063781-113952
X-HE-Meta: U2FsdGVkX18C8wOtF6AvJDDSSQlfM0KISiYcap2o1I7YHwktTEOWHHK7xAdbF4eOwVrkbTLPX1sYHj00DckQtggd5X7oRcEwESs0GpJsznpaR5DSRJZqSNNjRoXBhlF/f80RreMeBGgtd5CCRQnVhMLGH1bZ7YOivrV/Ab9XLgcOhffqizwUSwNWNvo8/xjQpqrQY0R+nIddOYgM9OEHp1s05bEmA6cE8PBH6/i/FDGrv6TeCDoe6JkJ8sc4TBagGu1NepFI31WP/IxlKXjhD6Y1GXSs/8qT6dTUQTA4KcuYIwfBsDDcznrRxAfwZikwsDCFJO1lshb/Zhrj+SYzXW4TotBYN/s5rMEvIKCAa3yz/UJkYGc4CHdMYvznD7woFwpd76Dnsd1+mwL8RNvDcTxbQWcLpAL1LhL3YXSj511tsvqMiiD71DrHffiId4ILezpFOvUAgt52PonxM97/mXC+Zd73E56pCwGRr50IRUklXie3tFJAphuHJwRMj0trM5988b8KN5OAE5z2G3czFkYNwTSRF4jNrG3HOXpfri11q4rY5sqrPc0JGKt3xNx0ZlQlkwBf0S7xYXFvLNFUSc/GDnw0znDNIaf2/ZEOKQh58ppx/9xsD13HvAQ5KLeGb3MRuiBReOymXvuzHY/Wxy+Bcj86tD0E0uMCo6iwfmXoanYGPjZf/tMYUoscrWxRmMDCqW5l7ilavDPGaIevVBf4BKh7mhbzM7z8FDvL6XvtdRbLeULhZzR+tpM5YvClfkju4w0WMLkylqsdLXaVuigjF/2KigqHPMYJmLzvw6Lr46fQt3o4VEWXrOHshZe4PmAgL4A+JqIKBnVwyCeWxA6S55KyoDUzCqehdMLhOQtFGFx4pHGVevcWZaixJTKcDjwaoXB5CXdgtwPABiIEZdOx258qxQfhpy6PTqUlb0XeBT6eGgkIDVYRg/yeusYrFCiTlRRJqmteLxyls4K
 kKGLg/OK
 W/HPCXL2wV+OZIyQLlYtK6FaGnto799xNTzmNx6R3v06K0AH4PN41xesPDRVhJOJiz7u67a64Gl4nw8622awAeU6rgk9hUblJ+V4dopxq18FFfNMhem27OPvsJZp4h/VZbj373yC38/vviBILo1vSzsc7lXYtMqOwr6m1jCpBB42jQVBojEaDI1JJmxH5D2zQi8pMaOjqFxHOtMQPS+G4xkksTZKaZfTDo/GkJ65VDDyfMthjBGx0ZLws2ya6cJlUb4O+5KLfeBZqQffJpfe80AO6yZgh6AVdVHrkjmiuBq/amMeVAyWqBFU8QkKWe1c9IjgKOfbwSANb4YYeeEcXugL13gYr+t1LBCgxGSeGaipenuoGP8Tqfmao7RCRR2FR176bvjGvAS4Klywq/5xxmYCIMJNiaRCc3TsWE7EEYqn7BB77jsTVpfHYkMhOl1krSG4z8+2vgy3Y2VXJP5h3WR+Zbanaquxjr9oBV+PnIp/5FehjsH578BgJKJ+1JOxzMxTDFAV0VIuBN3B3uIPN7H88UPYO9oSwKBog4SnSc8l6BqPKDVZS/4KWjN+XzDlp8Bu/Lg3oKzc668BGOnuvXJfzw2A6okruCDRsvAmOrRvMCeuEq2BzpX8e7bxJSNPTVGTqcQpT4fAAK9/cENXAhe2N/lrH2EMSWgHdKGt4wEoPsbxf4l+ddDGyNXUQCj7CVL5ZDzejjp8rSG3Os7AFHx8QsfhJLSkQqpQr7CbkY0aRmr0wJbohmIBD3Qa6lTZtFIKyGfWJyN1WKKV2G733hRsu6noBQFu45Oaq4dkF0yFEY1rsQKMh6nrIm7WuZeOeT0Z8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/cgroup: NULL dereference in test_cgfreezer_nonleaf()
  via cg_name()
--

commit 1df209888c185f01c0eccdd24511bdf071690704
Author: Shakeel Butt <shakeel.butt@linux.dev>

selftests/cgroup: test the frozen state of a cgroup with tasks and children

This commit adds a selftest verifying that a non-leaf cgroup reports frozen
only when both its own tasks and its child cgroups are frozen.

> diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testin=
g/selftests/cgroup/test_freezer.c
> index 266b1a0f889f5..e24e977424921 100644
> --- a/tools/testing/selftests/cgroup/test_freezer.c
> +++ b/tools/testing/selftests/cgroup/test_freezer.c

[ ... ]

> @@ -804,6 +805,109 @@ static int test_cgfreezer_vfork(const char *root)
>  	return ret;
>  }
> =20
> +/*
> + * A cgroup with tasks of its own and child cgroups is frozen only once =
its
> + * tasks and all its descendants are frozen.
> + *
> + * A task frozen in a cgroup v1 freezer hierarchy sleeps in the refriger=
ator,
> + * where the cgroup v2 freezer can't trap it, so its v2 cgroup can't fre=
eze
> + * until it is thawed.  A stopped task counts as frozen and isn't woken =
by a
> + * thaw.
> + */
> +static int test_cgfreezer_nonleaf(const char *root)
> +{
> +	char *parent =3D NULL, *child =3D NULL, *staging =3D NULL, *v1cg =3D NU=
LL;
> +	char v1root[] =3D "/tmp/cg_test_freezer_v1_XXXXXX";
> +	int ret =3D KSFT_FAIL, frozen_pid, stopped_pid, i;
> +	bool mounted =3D false;
> +
> +	if (!mkdtemp(v1root))
> +		return KSFT_FAIL;
> +
> +	if (mount("none", v1root, "cgroup", 0, "freezer")) {
> +		debug("Can't mount the cgroup v1 freezer\n");
> +		ret =3D KSFT_SKIP;
> +		goto cleanup;
> +	}
> +	mounted =3D true;
> +
> +	parent =3D cg_name(root, "cg_test_nonleaf");
> +	child =3D cg_name(parent, "child");
> +	staging =3D cg_name(root, "cg_test_nonleaf_staging");
> +	v1cg =3D cg_name(v1root, "cg_test_nonleaf");
> +	if (!parent || !child || !staging || !v1cg)
> +		goto cleanup;

[Severity: Low]
Can cg_name(parent, "child") dereference a NULL pointer if allocating
parent fails?  cg_name() unconditionally calls strlen(root) before the
combined NULL check runs, crashing the test before cleanup can unmount and
remove v1root.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129183524.1052=
436-1-shakeel.butt@linux.dev?part=3D5

