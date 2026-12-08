Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3FDA606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VksQGdBm
Received: by kanga.kvack.org (Postfix)
	id AC4636B05B0; Tue,  8 Dec 2026 10:59:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A75506B05B1; Tue,  8 Dec 2026 10:59:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98A576B05B2; Tue,  8 Dec 2026 10:59:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5B9826B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:59:47 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D850512010F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:59:46 +0000 (UTC)
X-FDA: 85521276372.02.0BC0B88
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 356FDC0010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:59:45 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VksQGdBm;
	spf=pass (imf10.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796745585;
	b=Yexi9cpH8zXvQcRrUUocEBT51O8weTkF3QjRcwGEOxu+W34v9ihojQYhqKDdDe2mq6C5bk
	MimgKYdPsPQrz39/w4zFVi2boZOkzZ4et8oOhd6N4jeXEev3b8Bioe6/iJCJqT8RRLXnRa
	VM+EC9y+u3PCnfROq/WstF+ybrisR/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796745585;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PbBc8MHZ29xacNhZ4WlLaBjYj6Xf+LlPVIbGoPM2sbk=;
	b=nVrBnppdNX9Ds2CBwkx39DHiZWJqCPrRgOyXq1zVLwnBn3mYinTFDaeFBFY67WWZaT6phl
	LgTNc52mPcKSCFfItf9hNqhHk84fXwnsfiV2kWlcYs2Iuke1xO4hbVInssvXEYKs02i51w
	L85/SDRfyTcBD8rvVhz2WNNg8fh6jMU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VksQGdBm;
	spf=pass (imf10.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7EDDE413DA;
	Tue,  8 Dec 2026 15:59:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED031F0092B;
	Tue,  8 Dec 2026 15:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745584;
	bh=PbBc8MHZ29xacNhZ4WlLaBjYj6Xf+LlPVIbGoPM2sbk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VksQGdBmramOu6zMD72yitUOKhBsvORkLRmeqKmHwVX2lVCW+LJidkQmf4LQE/7p5
	 WbXpIxdtyJOsYCIv7Edry05NN1rqPF5yyFhPF0QA8rBDCH/3AAUDDCrvv1stcMZhv1
	 HcSbuhiAMvrYhwN1JNi3zDZhJHn0dwaV/lN5IPUHudVXWWvE8S14G64cJU0lFig2tv
	 X/BNS8Boi8MTdLE4oGSuRei/byuyvoGdmgXvs1AQ5VmV99I70A7XcRqKDmYR50Hvxr
	 eVlbVxMl5jMEJI95hwUSYDd25VfJsU0ImevUDWkuI1H4qyZUKXpgagl4ljAALkYBoX
	 eLzwaAAQtvacg==
Date: Tue, 08 Dec 2026 05:59:43 -1000
Message-ID: <f9bf86a3423adcc0fba70ccf6a645b50@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 04/12] cgroup/freezer: check own tasks and descendants for the frozen state
In-Reply-To: <20261204184041.1489976-5-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-5-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 356FDC0010
X-Rspam-User:
X-Stat-Signature: zgsnfngtt6dymiqonifjr7sha5oonhxc
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796745585-551138
X-HE-Meta: U2FsdGVkX199Ts2D+q3oNhLDHyOiAU8HRgHdveP6oCGN/ET/6tUKnWwdxTXbH+OrALkDAc+0VtKbGVPWNbL6ry1dGxA7NFjQbCWMvj/GILWPIgDjRD0TL5oHrunJ3CvIQggmDKuXTCg14/BQTy9vkw+RVWZyfwF8+sVGXaTCaC7yostSii9OJRSIqiqUop8OXN1ArijxJVw0s7POfo1fVNt5FYFBVSynuWH/aTDpPCe0W7PP4CIarJS7ydeJZ5XcmZRNMEL7NWlN4N6ZLPZYoDkURMD+gTZpinEpIro8sbeuev7mYvFx6aM3qt8rUPgWh4Zpm6eGQkyGJyB8Z4LsnAagAaZF2pv2iE5pctC5DVy9sHVtF5TN83Tg/P6rZQaGkWNTmvl89AKnwTDh/Y0vZHpY9+ruX+VxfpS0sRMroaeGo/fynKHfsRVsuPdRJ3RAfSbw5jRC+QGh10XITcL+e2znKjGB0w/G8EOAd8ivc/A7Hf2IDfedC4C/fs7q3KWVTZlcidLdEV8u1kDGAHu8fkXtdKkySnisA+rTygTO4zladjOziJ3uBtmtvMtyIfJ5WyCWztJsEPkw+lPs9DmH1fpo3i0Tg+jeVbbs0eKjyy7XcetbiPBh09CIGgb6KCo1SZMsltMZ8nTO2IuzN5wJZ57lepmThY9STbtooZfnzIvV8zm0pKcDDa2ElbGdL3b1aXV50ZiU35FKSSsKTpD9wQ6LFIzllHvjaTVyL+AXRZs5kbKe8mjOwcICJKt4tSNkLeK2tBUSunh0GbEUvzbD0d8wtUYzjOSRVOxag8siCaWwd4rPyxm/M7TgM60UMQQRpiTl3dKJeTvZPjMbvgLya71ycfC3Tf+PSY4dKB3LuxQwObJTYrBzIsIKqKpjG9u8OVvg0WCSna6dmBzjlqz3dpyzA2ekor8FZdn+XZEDZTYMLWEQsgUK7Ldf8Mq6BMz3UR7uXUEyLFhRIYd8QoJ
 Nx+N/E5o
 S5IAsMQf5hkDF0k5CjeCehbPWRSn04t5K/pYUWAODD2B5YlP2Zc7M/wKpXXygMxTlCz+B911tPoHPZfXIFj0Ig5UFrwSt3/pZUDNfbKTsL1hSq1lFfYSHnSTYXROUIABav65TiicuXcZS/kKKPz0+dwkls7r7fheamk8pgO4S8CZTgcAfo6SSXO7O+CXkxLhhvLPDmpCKg7zCUuD9dtfjqBkJWrWhj65t3MTiU0Ci/BTa3xAmmBTYvsXNWGo1PoJ2QKXhR2XgVNhR4CyEp5KxGoqirGemciMTElmdEBtGHMtkrRh4opa4pTT1W/N46iA08fqYaam34WUYScExJngdtnV+x0cDoSQZ3q0STPz/vUZDkuKxivqQtMLlK590Q4SU0WPT/BHQFKDF/FshhXoc9txCSgfuN5szljmaRJdSF2GJUyYO1h8wGESt71LuRhccCeNunoaGUwm5nj8oEhHu00NeXLdGaLG1SB9IflitEDAIn9alwryF+/YtXu2ebUZOzw7vkIOC8HEZWaY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied 4 to cgroup/for-7.4-fixes.

Thanks.

--
tejun

