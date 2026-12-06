Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67F6D606A32F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 10:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii1w9Z7W
Received: by kanga.kvack.org (Postfix)
	id 6D3946B00EF; Sun,  6 Dec 2026 05:03:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 683B26B05B1; Sun,  6 Dec 2026 05:03:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 598DF6B05B2; Sun,  6 Dec 2026 05:03:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3CC166B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:03:41 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CF1E6A8164
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:03:40 +0000 (UTC)
X-FDA: 85513121400.05.FA8D4C6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 3EDEB100007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:03:39 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ii1w9Z7W;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796551419;
	b=xsn0KfCp6MqS3GS+rAGrWb48q29tjJrooFTNjg17GvSRcptrnAYAQ0bQpeRBBATX9qhul3
	gYHTX8qLxwkB+Ndk7wdJooQP3niVnAvuRU8jym93oMmjh4x7lEagQxMyjqMkjPLOjH1HTr
	68qHWKUri/bjqPCf2WMLUZB6Wd50phQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796551419;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cIISyS5nsNgBNs4eHsjJva8UH5pnh3AJuvECLRUeJHA=;
	b=qQO50mxvkiNCW/yPkce0ZvOSW8CQxaisBQZXZjkHBCQWuq4Cffpexx9xydhja1eJ/dNiK0
	F7nKQsFR2mhwlKaxo+++gWTpWhVpVERxRCnFe6JeZYQ4YCieV+ZTDiyjcrU9TCBnq7hQ02
	T95dRoJDImX10pgkRyfz+hxZh+K/xZc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ii1w9Z7W;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC56D60D44;
	Sun,  6 Dec 2026 10:03:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BD341F0092B;
	Sun,  6 Dec 2026 10:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796551417;
	bh=cIISyS5nsNgBNs4eHsjJva8UH5pnh3AJuvECLRUeJHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ii1w9Z7WYcRG6SYSmXSPbz1zhExTuORZPzjTGrWn43RapZ+jH65Ew/Wj6wp+53J1H
	 zQBufE39XoYr6UsnTJD2CoChP7CVlLxzk45ACk/KeR6rfeOBxLpTNFQoHv5ytULoht
	 0T+CsIMDuOylcaQAxfweLt1uMnASmOM7Fw4riMD9UPD+2w2k1d4yw7ker1z3c+AqHd
	 RtYe+53PpnPQOhXRxEq7sY+6lysE55GRQGoVpxt3tHnIWj8qCIhypPt3Z5+UUB9vMQ
	 XLWmLH6i/9ywVyAujaaQttOLGOxb+w1dR4UeNU95XCK0wpZi8RuOLkGjzMzquh75Xd
	 xLtgfbvSQ27IA==
Message-ID: <sashiko-outbox-252328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] selftests/damon/damos_apply_interval: handle early
 access_memory exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261206095226.310682-3-lienze@kylinos.cn>
References: <20261206095226.310682-1-lienze@kylinos.cn>
 <20261206095226.310682-3-lienze@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:03:37 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3EDEB100007
X-Stat-Signature: 4bp41ohnfjd7pfk5x6oruioe98kwokup
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796551419-889944
X-HE-Meta: U2FsdGVkX182jcmkkTaZGbW8jjRO6Fj7PZac4KM5De+C58rhZzvvXhKuZvfkAZOqmWutgj0/ki78fVPyGvaY5mldNkUpfh0QKxSBwFsUyIxmNx0L4XtQlud6C7eS4+ZRvqwBJMfwgAeoQFdRjFFwnKtoTtBzvpvEl+ZeRfF5qqT98BxHNfjIEW+DKk9G7O+RqN/MmruZgTxru/5srIR1ZpD4ygcuzDfUpKWWoxqKSKSC4scFGT9hkhYoQe+KY0B/gOuHGT1Jwtl7jeR2p610MeNyMRJczvGP7V7PryjaO7Y79+AmixOZLQ15jXpwmWjwVm7X1e78dDWtgfXFTzXDTyIakQn9uXSZRWVhgV8sV+ax+cOoobiwCLaxUAFXnFsIC50L7INlqxkLpl5A2oJOkLPoEvPIMTE+i7/inATyv30T7oSZjCtTd6Hl3K4InLm+I63cuiX6qfYT7Ph1Z9dQ140XDByo0nzyGrQjbmvbThFZhzi50mnrNSyn/dcZhjxVakseDvzet3MyyHlTeSnygdOclfxbNn8or9LCr4SaojqKinBWmiEKTHYxnPanC8Ie5Jpmd8+Cy8xa4cCSqDLbTET/JfvVqgnm9hkmm9CIKyG9Oy36T3qeWyeYhKi6dYhHRtN8TQxh6ltVcE1WpTsa+UQ7115hWJp8gUn3jf0uEoO5fWm4JtpkeVulZRLLiH1fLLjgGFyj0DMwC0LhGfYqo6zmUTPUxHOA0VR/e1m16e4lm6KyoNzljEyd1kbkEuhZFKrhTMRyWgka16w3SmNSHhzleyCAghatV2veX92TAxuh6FS2RyD0O7xq4Lm55k0edu+jLqzfo3uiSLGw4bBlfBQyFGUe2husxMNGBZh1iyNjjgNVOvgKwEXLm2d8Y/vN3JWOQViuuFqXF+UuoNSJRA9cCcOd7g0dzue47Bt/sBoySCcNgdgIDVnNfIbtLB+RJSXUMvYZjFOhwRba3AM
 NJrWFcge
 mrV+O3j78Gdr0SalLnd0/yRMckMeetmHMHEMgo9jz/zja06/h3GCMhFj6zbFeF2vfHEZ0FK0SWh84l/+0WIx6PxEHKhxRkQSPTa0DlWGhLVOaFAOw328Xkb9tp5U7bTBcxJ0huON80nI2P8sIZip9XpGk9lhv9CEQgOVoYt7kBNvEyecKHED+aV17aSa579J8Y3+ImZBSjpwmXeokOREhpJwtpVZpFFLVw/oz/cL7nwV3j4ZZeQaZJnZ5gOSqVT4sS84NnR3/sr4OJNxnAxft13oijr3sh2FIcC8/TLsitXpt02TFEide52qGqn5dFiympFPnXPylrc5qgdpEZF/lr6yF82oCCR/rx2wneKupJVNGsAPak7kZLpJFU/3TkiHN8/TLjsIc7W3ohxCVtLh8qJc5WVe9atQHWLtx/nwYIIkcl24vs5r2OdLdWNKciMWO+UO7n4shD7MGrJKm0m0ufZiXn5OwT0SJcm1rG31Nw6J+25tvkXi+Xgu48PM0foglmWRaSvR+nPARtUlL2ooHbPH+woRJgAcs6+gcrefocSDNV5SD18MMhQI+JT36XIcdaKs/CFJJghZnqjCBxRLrtQIpd6r2VXuh09z3oG6pbVwms05j0KQ7niEW7/bOOPa2AHad8i8KERwEMg20q+35EoA7EK3NOGYklq9wyg7VL/zbakvdpFMIHcAGa/sMQeAuXnBPMBljZm6Zc/MqY/kkib/GK/VWfDKhgv1p3qsczpQtYc4G7tfezAbmoPBVbP+t0dt/PrzNPOyTWu50WjM2dlSHVrKkSG57yLUuhjrIpuQW/2glG5awd1/m3nreZ5YsCn4XXZdQ64Kdlk8=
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
- [Low] selftests/damon: missing Fixes trailer for
  damos_apply_interval.py bug fix
--

commit ba843c5ead980821fa4662a5fea5fce0c04f903e
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon/damos_apply_interval: handle early access_memory exit
>
> If access_memory exits before the first update_schemes_stats(), the
> schemes' stats stay None and reading nr_tried at the end crashes with:
>
>     AttributeError: 'NoneType' object has no attribute 'nr_tried'
>
> Check for that and fail with the child's return code instead.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes a crash in damos_apply_interval.py when access_memory exits
before the first stats update.  Should this include:

  Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply interva=
ls")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206095226.3106=
82-1-lienze@kylinos.cn?part=3D2

