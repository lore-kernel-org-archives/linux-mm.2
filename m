Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B46F6606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 18:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ckHTyuKy
Received: by kanga.kvack.org (Postfix)
	id C28D76B05B2; Sat, 12 Dec 2026 13:40:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C00516B05B3; Sat, 12 Dec 2026 13:40:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3DAD6B05B4; Sat, 12 Dec 2026 13:40:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7DA466B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:40:56 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 526B0120A00
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:40:55 +0000 (UTC)
X-FDA: 85536197670.14.D842010
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf25.hostedemail.com (Postfix) with ESMTP id 588B6A000B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:40:53 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ckHTyuKy;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797100853;
	b=zgJFhhNlnuHvAq4VCOBuVFrAie1EHDjvnV9WZbbgKEt3p9xNZOuLepWn/wmK/pk3Dvxrw6
	kC3DZzibPBNlXXyBxVIK0M+0soC0R25GzHPQaOXQECXuPDrxBO4cYMH+b7ZIUkCkewfJws
	wz/yaUQa8hD0kHF/t0+oS2loLAc1g5I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797100853;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
	b=T7Hb+KorYJvLWCqaDG+EYcMFvocBIb5IWGbnKI0oRzNAxvwPi7zx+2XR2ukeUvVsecK5KD
	a5f7oVKkMlO8YgYsi/i/ykkXQ7D8tO9TSGsiuBLX38gaP1+Kd/6LbRuluoGjMPBpJcvomK
	Rlr0YbnV1pbule2UMnPVy6eQPRgyaak=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ckHTyuKy;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so15978955e9.2
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797100852; x=1797705652; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
        b=ckHTyuKy1f2CAI4N8b6+iAhkq30u4ZgzCSz5WuGkEPgUtGZPE3Q8GBozuHt93HjvyG
         j8yW+SRWxbPdMLGWNP9DMvdFO3B3c/zfTLIUSDWBIT/yZNMRPFIohO4aac6wdiCKIODr
         aGp4qVxc9mZljdfd47j8BQpFi1x7KGA5Y2ue8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100852; x=1797705652;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIYX7J07Q25cwgs7YXXjDWuxvKUstQUnZ62PWDRziVg=;
        b=QXlezNg32wW52KRtz8ViA9f51z3vQm/j1aCdVqMQUoY1/RL5AMHb7r6oYoMDpXvGIl
         sJ77ghCxvJ5l09K1XdPIsLZaQu81zUA9BREqlEhotvMfiHs/vXZ4BesNnncnhcIL6Dwq
         SoJEtPQx7N3obIjG+CyrZFd6ZoYBGvZWCAEW3BQrdCaitxJcn964Si8FxAARxr/Oe+Uw
         SFoEnrIuBGrMJBSIgdM5MCdZ6Qj0mY48JsLSpI0Xxn6QAuwW6wWXqtn/VEvEmzBW4PLx
         bPIrE7VqSs7ruM4zhmh8nVR3dTGB5gvOOPoEFF4WuyHuc6XbPD3plj5QS3UmYSdIMpfK
         JczQ==
X-Forwarded-Encrypted: i=1; AL+hErHykTHQ44NEeQK2KgIFnGuuImhB3qtdyOcFf8oPktXeExKQdo74tzM1t6NteicZY05UfXnrEsx5Uw==@kvack.org
X-Gm-Message-State: APuU4Z9EESxUqkTcdG8VZVxezFfS92xKOcdl9ItgDyej/hMtP/r/4F3q
	TdpnOiZsGrAsWTLiqMX5VASRuo3LTvV09/QKB0MsTNbzo6x4bMHKMr/3s6v77+oBWIw=
X-Gm-Gg: AZFdTZd8pKmL99m7ulN3+j6mbu7hKcOeW+FeRnIBP3qjhDs8HBHU1NPft1J/wiSMjQ/
	uvN5I81fJGVmy0g9sok2gdqXDnoLmKroEfGiBoNRCn5ZvtuFwEvJodit1E2WWC6+JLVfq7g3szW
	jqX3rZPFYZ588FcZw4Rr0Z6nb2E51v4B1SGpxRcaqtRxWx7Ji72zaEUPPZHUl/H20oZ7tiwZ+E2
	PSwiltIz5HAMZoNfyxl3tjwrvPnpOtQyzuuJE4dt1Rgs9WRpuPA/YulkZ7uV4WbWOV2zQukGQur
	FuJOJPFIfQu6jkHp4LvNDJUroMwlyZLTTqNzQvjje4x1xFJ5H4rXcttv2o66kTnZzfjqo047L3w
	G7/5mWPgzoW2ZfW1ON2NDylqS3QAY1Dn6ZgIyuesiQxZFCuNYvKdmV4eSIQtS7r7qMYUVtJI9WP
	Y0gXsgtozvnxoGUe867KNhuqhZUi4auBPfZkNZKXRCkuqJrwVJacAM/hxKa3JhVRD+c7mQnsTPv
	Je5OaeJ5Wppspo9BdlrPAOjiI/cSjM/H2tJy8mRoOOOAWbJPpv0UmU/0dbdeSrNpXDhdOgikulz
	rAUGcuTrW05E9/yjMeKWrcYIyzfI1o7axy0j2XmsnW1A43EUjNRO+k+ABU0zSAfMzQo+ZirA+zq
	QjEksegFVOn9+vRZvk7bXN/Y/kS4CERjMM52LjqplG32kxfbsZbxaNbOZh8EC2g0r+dVGtOW+Zm
	wkBqKIGgjGzzRCBPU/oh1PqBWvWpVD2g35KL9yVc5mvm00KIZHbcVa4MA=
X-Received: by 2002:a05:600d:4:b0:4bc:38f2:7022 with SMTP id 5b1f17b1804b1-4bc38f27139mr12467055e9.9.1797100851698;
        Sat, 12 Dec 2026 10:40:51 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm210738675e9.5.2026.12.12.10.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:40:51 -0800 (PST)
Date: Sat, 12 Dec 2026 19:40:47 +0100
From: Chris Down <chris@chrisdown.name>
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>,
 JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>,
 Josh Don <joshdon@google.com>,
 Sweet Tea Dorminy <sweettea-kernel@dorminy.me>,
 Chuyi Zhou <zhouchuyi@bytedance.com>, Yafang Shao <laoar.shao@gmail.com>,
 Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org,
 linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
In-Reply-To: <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-10-bgardon@google.com>
 <axpCEDE0qg3Q4EhS@chrisdown.name>
 <CANgfPd9JqJuBnbGB26rj9SFVDJ45iWsoP-z3mpKDOKnPxk50kg@mail.gmail.com>
Message-ID: <ax2VLxjzUfsMNim4@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: gtaae786qgequojz4pybniye595mqrsa
X-Rspamd-Queue-Id: 588B6A000B
X-HE-Tag: 1797100853-298016
X-HE-Meta: U2FsdGVkX1/6IHZ+lpsVtJTDWBFUw07Rh6WUoKES0LU8t0oL2vE2poYaVedo3E7DYhmbOuprPPL90UviIgzmqGI9XKGc6YdL2ZkJur9Hg9CWBqheTLFH1uSePTQjooXIYVxENBMok2sZciNtMM/LdarG+ekA3LuZ5r5AB0580ggcguL29Pxdz4GzIAI/4EngvOW8yqKf4Qtc3RpJzv8CV3dR8qrYjhWWNhhNTrZZ5KvRSEUXzsesK66D7U/b8bP3MbRtQCMNgrz1+ADMtLeMZ6PWU0cZPQNeLxjTogyr/uGTXW07p7fr8XVQ1/451IwUGPNzT7mpNP/ZrxttJFsdS+KF/XYxZdHN+IW7+32NKQw1KiAYfXsaUoDxcWzblQH4/oLs+CutZmGuvv3A1pHJrA8G4Yi2sJ3Ve15FadGWs2DU9DbLWAj/XuwmxO3SrbRktA01ARaHhG5HFabyAywYteYogQmXzqiMByaO9Nb4/t728Gpr5pWT+SjxnjLpeluTfp9CkffkQoj7In/j90Ml1ObBWJBL/9YVpFJooNW6gSiIURiaD49S23MeV2WFVF8hMNNcq3+rcUbAYu1/yP9vp5ma+KUx2Q3WA6jEUSb+Z0BxQawXJ1q1kRAtJLX6ockQkk12x5HaK+M8UhHMn3g9DLyzK67JfffsBVPdlXghI/z9entxjI61P2aOlK5NyV9Hj5BbWA8XOw46/bVeqVReBmVwG/rjDI7GUiBbRelmz1Jq4KNkW31/RgwAStPfVxwO/Ry+s9VgRlvqgCgcv8sbBNKgcs8O59GeaxMNdIJwX3S/7iiPL8ujxusw3LYUOM3FpwdanYdgiGxBFMPrPr/s28VYGyLHP034GqDblOhaoN4NIB8LbYBhU9h2G0RY5c+kCKHR7sS8vPR4QPV1aFdft7SFr8A5fZLboVA6Xecg/K5nbYIn3CfLizz/ME21ik6mWom/Le5eDo+q21LkTsr
 jmq+drVI
 Hb7qxs0MrmJ3o5Xj2ldiKK/GzdKFhCzXUzIXnT9XY+5Jcwkc76h7YPt49jxtZ7j+MocHL8Qp3zH60fd8PEdASVZ+fEfcnF8MZcY3xJ1CDhluCb2r8iv1OWzj0ArfQTCWUyxXqn/5otrJnnZgrb7R06e+qD9bucES+8LPVEdRAWCfOY8yPh0DgPfMEuvLxpLePynjwaE2+03KyeNfHq3ksOA6jJDXR1wECnKsR8fBz4qFZ0RbY6GgXAD7XLxDjQ9gqNByli+2YC4YO0ptsBZE4RdVb0DiwFbQuVV2MAJUb87vYX6QY5oXAZd3U1W7l/HdGfbZS8AKy+Dsbeet+M/NvNwvsAxIU0CJdgUcgiGxD/NDzLaCm0V3e4OM9jIRpnPHquymoQqbcmV7rK3RtQnaN0OznRyPB6/3VFZF1IKBTEkSSSTRiDpE14wmGMwLzgwM8BxN+4j93Lk+g1dU38E6atTCcQ0D+95fhA7yoarwr+rVFo8l7YVKeEsuJcQHCm1poY5zl2uh0zVkzlYMgKjPptasBdje8M3Y0PBJrYKi06ni5NkKTtp10lB8soq9L8KsRpYoemQMK94YmM9SWjQ2/J8GLH+KmS+lTTpK7kviGTX50dxZlCf0Z6u9gF3l8kN2XVrxPwd8xlO4JfA5JeUa6grjiAls3F3HtdubOIWky/nFl0dmRKzdCFABlag7Y/b7Y+Z0q539bT7Np5AUs13E3wiYPF4bTlbxsBxx/iJBjoO6oNE+/bTkVje7c1UVGXCVFJXbfya52kAKTIMk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

Ben Gardon writes:
>The divergence here from systemd oomd is that if oom.group is 0, we
>only terminate a single process versus systemd oomd terminates an
>entire leaf cgroup.
>Not sure there's an obvious answer as to which is better in this case.

Yeah, I think killing the whole cgroup is the better default here. There
are a couple of factors I think worth considering.

One is that systemd-oomd defaults to OOMPolicy=stop, which means the
manager stops the rest of the unit after an OOM kill in it regardless of
oom.group (OOMPolicy=kill is memory.oom.group=1). So a single process kill
mostly ends with the whole unit gone regardless.

Another is that in this case the policy picks the cgroup by its pgscan and
memory.current, but then kills the first eligible process the iterator
returns, which is usually the oldest (probably the service's main process)
rather than the one actually showing at least some leak heuristics. I did a
quick test with a facetious setup and in the the first OOM, a 56K parent
was killed. It took another OOM to kill a 240M child even though (even if
it is not the cause) that would contribute far more to fixing the
situation. By contrast the traditional OOM killer went straight for the
child.

The rest sounds good, thanks!

Chris

