Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51989606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJcPesGG
Received: by kanga.kvack.org (Postfix)
	id 460DB6B05B5; Mon,  7 Dec 2026 00:17:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 438646B05B7; Mon,  7 Dec 2026 00:17:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34E176B05B8; Mon,  7 Dec 2026 00:17:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0C87E6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:17:50 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CF7FEA08BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:17:48 +0000 (UTC)
X-FDA: 85516029816.21.26DC10F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4507A1C0003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:17:47 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=gJcPesGG;
	spf=pass (imf21.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796620667;
	b=WYmaPnUpWKAeKGneg93fh1d5LtSTEgM/F3OBo89BENFtt1FGaqN2j3uFLfFRhwESnhheo9
	6puYvpPfLXB4zRlUGFu7qxn587RuKiC31uVtq+0g71EgrwFHkZ81mfPPE0oiU6GPlx6zam
	CxjsbUca5qi/IbJg+hZKdg3omP1blRE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796620667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DbHdGY2IBZbnH0WPsUE+U8DhVtrabKiWtwZ6LBe/u+8=;
	b=RBWVN3hjN3z7PdHYCJjh5ZAt6r54QdRxuqmbIfvV1EoOSCMgpJIFvLYydiE14N3js3+6tp
	g3hOAwRAaf6EYxSmxrmYMRybdXPhy3KtFkTcmx3G6HeuLMcVHMCyeq+mGiXor+XZKs2isL
	RwupsuACZxDo2QvkwHqokLR6xZ2Q0fY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=gJcPesGG;
	spf=pass (imf21.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4A5960E21;
	Mon,  7 Dec 2026 05:17:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA431F00936;
	Mon,  7 Dec 2026 05:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620666;
	bh=DbHdGY2IBZbnH0WPsUE+U8DhVtrabKiWtwZ6LBe/u+8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gJcPesGGVNlBtsu/jiVIJ9h1DbAJS27SPSw/xQtGy2Y1jmH3HgBCAxSXdWGIHhwKE
	 Ah24yKeVY12R1UoPd7Z/1GbBZGGufDRVMRbQDeyeV7+cZlaQD0YoNzaxtP4k95AeDb
	 u2igoB1nHdm3Bp9almg3yNgq/utRAFfvPDgkBP2IGPfIaCjS70jQ79xanWg+kkTWlN
	 aU53TeRL8UMTbyGCeaYMZcMl1NpWxLHMRtkTpATos9Zda65tAM0ZhsJJTezz2hZ7sJ
	 GHZbyBCyzo5T7hmiZjO9doTsD4e7NgiSJRn3LnwSMKpp3HexnzAc6D2jrqN8SW2vvV
	 ITQU/EMJYz4JA==
Content-Type: multipart/mixed; boundary="===============1078793865402974142=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <deccdfe7fb23e403e7300eedf562c01e3f8600781bf4caf51ea9ab18e0b43f7b@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-26-jarkko@kernel.org>
References: <20261207044042.3902629-26-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 25/29] security: Mediate run creation and entry
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org, a.com@kvack.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev,
	mason@kernel.org, ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:17:39 +0000 (UTC)
X-Stat-Signature: o4bnhsfs151xo144bp34cw1y7cdzzgyb
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4507A1C0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796620667-847105
X-HE-Meta: U2FsdGVkX1+XQek81sUd+H1Z5zks8tzAKnD2PxVXD8Wc/2C0fsN0zpIjs8b2V9krQsAnM/J8zQjJ1k3NeJFbN1JTzxTZYPKRCkhahO2N8h/k6/lbInGBHMOJbgxZawTjl7dstBqZBNYgSyR4D0+Rcu5QSz8xhb8X7bvb58O2bodcStAfywD2Fz8D6YetR9EPGO4IoBF4abGfVfsrKig7hDg67EdIQgjFxLfRpws7spUZnRI4F//rtHcJgFTjwYAlI1cB7zRS85l4EzU5hkb4TwAw4Rn7WyL0i+VM/KSYiEQUOk6xOzAN71b0DwYuct4YgBq+84F976y6Na3SAnbtLVRAnq+A3ulvi4wbqUiubuYE+Sv1U2DgLssrQ+hfszpkj8arLiO2c/cskAFDFwTd5jjP6XJsEduZxg2FPw8QYZb6O51W4y4g/2MUenU/lNvGcDyeBZQ2/n0Y+q9m4PG9ANAw88tfhUlaXVwOopwjtRYYQHHd6Y76cxXRE2HpFZu0tcnJ2v/QfBCcBOzevZXNDQNGcWeNR1sGzBIZJAoOVimSYpJIMJLRR1ftgis7uaM3HVj3TQj659SEgJgA3J1c9HioHVRZN30gSGCI7X2H5eFLu02Oekc2bDKnq0ScX/x4VLvOml7Njb1nntHa8kIcTJi8eWFwHmENvuQbV3iokB/ZwRJI7wrsx63wgZZzTawG56H3aufV6TKTDdBZmv2FVrF8IfopyMAVmCeQ+uDK9WliDwbqj6Q7ORldALJg0vDVc00VK87KE0QFfXMQ0GCl5QW+GCLikNlVZECnugL2f/P/IFiEP3WKrBsISOG5dEwgOSHiKCB02L0XjTiUaQwCpKafT/MAq/QfO6gQLXxh1aXRMbf2ulFePnpbZjsDXgU4ewLhxWAYWB8Tj5+e+EEIXGz8gJMGWRuV86+JtCSyRSBdlrKElD81fekQh7SgNT9p1ZAVzSM2PhuMzh3gkwE
 oaFek4LN
 dxOoDQpmiyD2ES3utgzq/XaVD8aTHNSU0IdM7aabFciaBl0gLJMTOTRrOcEoV1KnMWL+HxEUph2c6SeOD+sInLtLvMpLA0Yyoj7+GTAtKEbtKl0D6m13+lV4h/7JLHz1x+YYHFR4Lu+ql77VEforKhLa46vUwP9lybLUZeeJdNlW2nGt78B+WTX/Wx86EL6JIcH0XuI9jc4uhbRwm6XzL/5mkNOwRF/tgv4DqrPwz3vWNRdUBMBfuyBaq0HNcK8VWt8QVIkcPtRNge8uVvsVAhiC8pP9PGP9Wwl1zmuQlYgRFDAoQVt8qTM7a2i8aaZW/3nzCP/QOmUK/RJLBcjCglNtzZPLGjp9g7lhs3ml8XanWtB3yYNbHOLAKzLthMa6/VM6R1i4E1+7kKD40RKDye+VOhgHE6o3mGd5f6QFRKPuXdYVUTL5Qg7KfY9CGUETqCzgz8DeOh3pL96R4A1DjOBv7ovrvE+fa/6rS241sHkOiU98PQCx0f+hhR0+1s4la5YsqyHJ3alRZXVaXrLXNT8wZ4lAWVdOfjsNUmTDg3SG52vx1eoQCz2gq2ZaDseXSlDxNIuOhVwpU4vCd1GgLbCTi+oce0s05cJ4gkAimJzeMhr7BhKA9k6DE6mIZLRxhaoQxNUFUKujQ5zCftkG0+zvPp17aVP/9Xvjl3nNBUoosXyKQFz42m396RQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1078793865402974142==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> security: Mediate run creation and entry

TL;DR: Nit only: the runfd_put()/runfd_free() split and err_put rename in
kernel/runfd.c may be unnecessary for the new LSM hooks; consider a separate
patch or explain it in the changelog.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -98,11 +98,8 @@ struct run {
>  	enum runfd_state	state;
>  };
>  
> -static void runfd_put(struct run *c)
> +static void runfd_free(struct run *c)
>  {
> -	if (!c || !refcount_dec_and_test(&c->usage))
> -		return;
> -
>  	if (c->ns)
>  		put_nsproxy(c->ns);
>  	if (c->init_pid)
> @@ -114,6 +111,14 @@ static void runfd_put(struct run *c)
>  	kfree(c);
>  }
>  
> +static void runfd_put(struct run *c)
> +{
> +	if (!c || !refcount_dec_and_test(&c->usage))
> +		return;
> +
> +	runfd_free(c);
> +}

[ ... ]

> -err_put:
> -	runfd_put(c);
> +err_free:
> +	runfd_free(c);
>  	return ERR_PTR(ret);
>  }

this isn't a bug, but is the runfd_put()/runfd_free() split and the
err_put -> err_free rename needed for the new hook?

The old err_put path appears to handle a security_runfd_alloc() failure the
same way.  Could the refactor go in its own patch, or could the changelog
say why it is here?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============1078793865402974142==--

