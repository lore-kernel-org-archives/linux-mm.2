Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC895606A330
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 07:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDSboeho
Received: by kanga.kvack.org (Postfix)
	id B68EF6B05B2; Sat,  5 Dec 2026 02:54:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B19246B05B3; Sat,  5 Dec 2026 02:54:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2FA16B05B5; Sat,  5 Dec 2026 02:54:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2A0596B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:54:26 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 85225120139
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:54:25 +0000 (UTC)
X-FDA: 85509166890.19.F119C72
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id EA8E2140007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:54:23 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DDSboeho;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796457264;
	b=OIxcvNjhiiKFPDE7wcOamiW7KBuDKEgmlj9bG/l2R7ndeTjjr/HRPj7YnczV4R6nsepCrJ
	YZRVJDiZ8avQTFFGXbG9b/DQKzVoO2Qu+ZauwHwSOfxBilkLelheaQrUKOn3MqMaqdLSk3
	P243q23wtu6x70JqcDyj3MycvJsOIUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796457264;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lZJ5+FQYdQb5KzpfEgzf8Aeadm+adej2oO47q5lvHUk=;
	b=WnLwM57T58aQvfb+ovXAEAb94A3mgdbwKzPwA0H5/ODyp+DGBiKkENQmlLSt/8YLtgTqiU
	n7LD2E+JkRDDt41AgzImNou1JQZIOqnaRNuA8qceZh3K17yrtuZ4zfPSbLjiKVUq6F4W0a
	YpLENGXO4YoHzhbhXR2EDpgPZ0TBDa8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DDSboeho;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7DF20601BF;
	Sat,  5 Dec 2026 07:54:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11B4F1F00936;
	Sat,  5 Dec 2026 07:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796457263;
	bh=lZJ5+FQYdQb5KzpfEgzf8Aeadm+adej2oO47q5lvHUk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DDSboehotf/+aOYLgMdGMJkkfLtxKSQGpwBmX9ANOG1nriZGScrwjX3XK/ZR79nTN
	 stII/nR4Ddax+x0AakzAdIgc6EatlOCGnfKebliEHnaTrIbyoWg0YkmBaVa1lYXmxV
	 0972xWmg5SahzgR1KjWRqicoAN1srxFwcF3aVjFE6W2m3go+mgaDzNOA7DK87b4Eea
	 18blNt+1qCqPxzRhd3g8kGbGMRZFqTP/nppo2B0NTbya/+0t+AYl2PilqkcswFThfw
	 H8yjbY0PfdBLOKpSsy3UGffXWVMU65ipIDMYByFmG0Abcm7IKfmIfyDscQv9XWgIl3
	 v9LaST0Z0qd1w==
Date: Fri, 04 Dec 2026 21:54:22 -1000
Message-ID: <24a139e22ca6623ddcd12fac355a1559@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, Qingye Zhao <zhaoqingye@honor.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3 01/12] cgroup: don't lose a task in css_task_iter when a migration fails
In-Reply-To: <20261204184041.1489976-2-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-2-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: cc1waonfeknpp8j4xudauyk9wnchxw6n
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EA8E2140007
X-HE-Tag: 1796457263-596816
X-HE-Meta: U2FsdGVkX1+Kq2eXbntmgv1phpSbwU2FcomMi7eUE+nlISBqPIVnjzdXNq4nR/v6dbYTtW1owl3edAzU6Qqpa952gQGgz5cA0DG5oM0bjZcV7qi4ETUzf3mmvhJxT9Sv7Si82vDvYOvMOhchjFP7OK/n+N0vuD/DO2iMq0zNphc2JwU6PniovVz/D2Umey6bedCzMS9cdP+/mBjr7eBI/NjrA3rlXHfex8JLYj6sKaKr1nPlX3rJEESvy7MLLunX0jdTkOUJsdqAdLeEcucBntOfrjKuubzdlAcbNlgE1BI2hDUDw8HORp9kRP/Ut2c1CR58bn0m+yVXr0/I3EhFwVgtQGbO5a49+fyBTodnsNoZK9+2uvV8P+yeVBA8pNTtG6INI3TDm7YaBhgUbU8L9OGtm93VhAPHmAr3I45U2IoRu92zvjHoLU83j1ctcZxX6aHYgH2zRziVh2yObP844JURAog98tiEFKBVnOemdziLeaXV8N7fl8qnZEpbnlwDoOBVy5LMDHVPt63uRMTJFJh20CKvFkpX3GEkfaIM+pY9ow4bIXhHnuafzGWay9xmeOfDyVQUV97Yuw++RIB949cwlnPjuPyeuae4wqonNsbIs/9e+2tTEZAxk1i9qJtBHO6+MLXKVbBNfen1MFVprqBu/PBO4Cuzu9NajdqpOvL7EsrspJS4WexTluLM0whfEKJIq3MVrLM79sz3OdVJi9h17P6sGF6W8ibIfUH9MR7RBVsxYoquv75Jq8itpJ5JWmEvWXdN1D4J7bysJjqH7bEtWYFxqxcLS+9gEfc/OSA+YNPFZAx2NU6MPNz0RFZ/B3DH8EsOWkCjm8FT+s9LsL/3tMLUZVfQ9jcGjK1UoXXwxBOoL48SBUoqH7KLpYvb1Fo10kBc4NvMol84dctZKOXZ3vs8MHtbCQ1keiqBvwdz93wnzWTmBsDrg72ic1EgCvpjtPhkrnEWgdGjbuE
 vVCqo6el
 yjnpjs3d4OnN2Myq2cCEkVKcpOCEM+7xqvolj2hOstPuO9osJFdBLGxY3XDHasNBZcaNh0vKWW63RzD9lJ84WTEM2maKcMZAl2mhvWCvbRNLAdYGDO4bXUtDmbfQLiq5L/k31Vlu15FA4SAjtqoJ9j/CKTgjK2qDS9sQ3Ev5L/LrnGfyW/VFVELvKEHJ0lSiE1XbbPApGcQzRsCLIxUHJ4i7PsqmzroU4UH2jjDuaZsZBcyXtJeipmgSCSkVk71P0btyHxwhZD91puyDkV2K1Z3aLC2C91T2TdVaQ1fkr5BsclasVewjt7XETxG+e9yqwC/BN+u5/3/vVmmBSLXGN2AAes3jFVvHatfZgrfNRkNHfndrE7Vq97KKLYXYC4k7yuoyROAEpCqnnF4yxUc8Lls+ai6vy0vwC6dFDTbK/2jeKgZTg5l6ZLrfKm3CkjLBFJ4jrcSx6M8NhasssM+6P5XsJRLu2UW4yzHAgC4lITlSc9B290+la5m+IBm/GuSN1Q0zYI6BTl5QI44sH1i2mzXWX63Xa6YDgRp355Ul2H4eXGC24dq12MAcN4H6MWuchwPqc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied 1 to cgroup/for-7.4-fixes.

Thanks.

--
tejun

