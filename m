Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 027FF606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3fZP9xu
Received: by kanga.kvack.org (Postfix)
	id 350E26B05B7; Mon,  7 Dec 2026 01:44:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 328D86B05B8; Mon,  7 Dec 2026 01:44:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23F0B6B05B9; Mon,  7 Dec 2026 01:44:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AF3776B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:44:03 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 97DC8A0437
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:44:01 +0000 (UTC)
X-FDA: 85516247082.12.58D181D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id DDCB780002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:43:59 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q3fZP9xu;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796625840;
	b=UEj98Xi6kxb7pF6KnS3iK0yHwpMyLyOFOVvBcDmJLL9bLE+WPqtxEMA52miZrwQQ8WKEQG
	UALhosmj3g8G62tCtyMrgj3Gy5s5nXS9BCtwDZmXkf7XE1hF16rN0u9G+7TXPyC0Hn7W41
	NPC7/sAtvK0X5YfTyE1w9nwfBslfkV0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796625840;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TVc/vko3SvhUSEx6KeVclZjY4NiPxN/utpYT25FfE28=;
	b=CyWrf8a2DDUF+f2i6i4Y+H8nSHaSPWWr+NRlSaBjxs7t6YGn/HcWHoKWNPXf8bLkeAtup+
	C6I/PxzLVgCQFlPCshXa7aKHC1CdVMUYDgI4soVaOhPyoFWjEb60jwm5Qdrle7ShkT1Yqg
	hdtSRpb44q8b3UcOHoJCM2rCG7Zh/Gg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q3fZP9xu;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id CF5ED41F44;
	Mon,  7 Dec 2026 06:43:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 014ED1F00936;
	Mon,  7 Dec 2026 06:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625838;
	bh=TVc/vko3SvhUSEx6KeVclZjY4NiPxN/utpYT25FfE28=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q3fZP9xub1KcONYQnv1ttGD27I5rxONcqTpOzDnOZNiia5L/TO7ISZxXFWCRUSmom
	 1bYwWH7o/EoJsqnLyKVkRtPTTc42wwy1ZY6tFlxb0ha1+Rfmzgxa/Tx4loHAsAyKRl
	 5JiIfdZVGvjcD8efAbkKRMOPRVaZz6MqSP8Kc9blghzPNjN8XlEhlwXFFM00u2qUKT
	 V1NdSGC7uE0qvR0zONt/JkAV+cme9UozgYA3lbn3U3h2dsvE6ymYOSsSOKEbvA8aD8
	 lZZECdwKyTFbCB7YdcDYQ0FcmOoJIcPEeyba2WcW1BU97xYKlvd0lQ3xs6UXowLMai
	 f2Tjg0zEjtXsg==
Date: Mon, 7 Dec 2026 08:43:54 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v11 00/29] runfd: Staged namespace execution
Message-ID: <axZVqmI4W_TRE9_j@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
X-Stat-Signature: snxi4p9ub3xz4pf3upufj7s3at7ks8c4
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DDCB780002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796625839-855073
X-HE-Meta: U2FsdGVkX19yT7hQ2bSp6nyaO4HcfS4ZZtp3ppF7egD3/+leqpWA7s/s5TfnbfAIlps0P+2y8b2Jjn8+FrCH3Rxha+OosvLqSyVEgIt2KlJWu2su20mJhhjnNSQyYVGVnqksmgs1dlcfWArlJaXBkCmh7puu4ErqvYCSEazUVtQ01W/dStxNyATAx3LPyArKUvsEqJUqViSGtPkf1vDkLQitvE5g8gCnXwexqwaWhSNVoTxa6s5ZRr0wQhY8A+GiiwvoakVCfqQgC/vpXcpS/ksprqgl8EA//spqvn74qgC5v5H3pPZSKwkYHsUS3EnrMpaPWMZWnTtptJggFvJVe+VnUwiy6ekwQg6QRbHOMZTD9Sayy8BI5pJ0vBjAM4u6T7ZLDKi8W4pXynY4GMDhnlaM+Jgx5sVqXRoagRo4Y++Qxd4nyhBiXJG/arA5JTg2YPu5XKE7In3rVEhDT74YQHIfhf+8/f0aH2VJFFLlLDQjiCRCu5K1loAog1FGG6mpjW9tEospUE8jQnMsao2cLMuVvMtfR7T2+EAoJpOpBU14vY/ZIqvOov6MTxs902Q8AroxRW+TL6PxgQfYH7T+qIkSLpUcHoO2fk6n4JU3mXxV20gUHIJS4QKTEMA4RzLHUN1tyeUVSgVzleuwiW+3F+N4QMy6Mu628MZiajT3InVDGN5k+zovafqrr6x1x4udxPEIEErf4GLt5G232znZRVDMArfG6P9dPeOh1R4opc3CsxyoEzdXSgLCFI/U3PJb8bpdAQDa8P5nmso94QnWazCB5xMEXvBjJ4AyvmrVCrQzq9WQqOQw7dBVlExoUkmIrfloRHpnlFv1zlGb0+L3tXQ2gVaR8mPkYovBQBiNvJA8IkqJA/OAEODipiA2P0dABVKHJ8Kr+mPj/7VjHLvUD+I6cJ/5Gb3B+d3iYGfsmCfVxFTt1ouCX+0Xb/IrLb5Mp+BrTsYj6MMhEmTOi1B
 T0IqnNEC
 RvYtWVGmYHpnaYeXC9oo4TQcv5N5j9VBgzeLJa2B0TrFkUW1E4ZnhZjzibVdfBUoSTEVbMvPFRau26iJftwIz8+aXXke4+MwEaWpPMxti+WK70t3C8CKpGmZWtYwWGNzbnNu9lhir3q9QBs75Flx78t5As+vYoWRQu4HpGHdKF6O5NJcSdgs3F+jmqeptBa+m9Rd9zybBZm5qLlVkR8Fff7tVjtv6MAdAOf5jjjQ/sgS0H93j0B2jylrLPn8iSpym8oQqYB113k5T73aD3JucUOYHXgYko/AKVQFbitFMAV4tAeB3Z0L41xysCH0ID50XQ+djO6VmCBKe/K4qZ7p18fMyQos+wiw3T0HhBkoVu04OY8EGhl5mic517OjAYha57CMaxrWu84ciqjT/JzBg5VY7UsxS48s0y+wTMY5cXw7X0eXak1nqgtGTxexnBm37YgZ7kYwF6+h4gWJsUGQ3dJ1lvDg643nguEg4SGzeN4pzdENUrVwffZhx/lHyQgiQTeLd5yyD6mwujm/ilXVIZFXfxqFRI0tDiLsgjxptsuA/J7A6+NBD/gYZhzFBUCRCauTJOSmyhhtF6+HjiC0gnHXefosBGc5A6H5c6kkWUNq6Rz1IF4mFSWj0SV8WINPcYoIA9d8YRjc/HtvDYNvikK3Mre37yZ0q6AskId4hmF9WSnpiVwsJ4m4uZCHTdqiVa/hZKgFKb7RSlKdvdZsfbqYvixT+V421Sc8Gtnu2L826Et5ICNpJl4c0Uik5sQ8QZAiK3s6Iw5hub8/rE/VkegutHAegimDZ4YXOy84IXcyh2nI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:40:13AM +0200, Jarkko Sakkinen wrote:
> RESOURCES
> =========
> 
> [1] https://lwn.net/Articles/780364/
> [2] https://github.com/jarkkojs/systemd/tree/main
> [3] https://github.com/jarkkojs/bubblewrap/tree/main
> [4] https://github.com/jarkkojs/podman/tree/main
> [5] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/ucells.git/
> [6] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/
> [7] https://lore.kernel.org/all/20190217001152.GR2217@ZenIV.linux.org.uk/
> [8] https://lore.kernel.org/all/20190217001440.GS2217@ZenIV.linux.org.uk/
> [9] https://lore.kernel.org/all/20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com/
> [10] https://lore.kernel.org/all/axYge9SX8wyIr1Bn@kernel.org/

Bubblewrap, Podman, and SystemD are a bit too correlated targets to
derive any conclusions. Getting any of them right gets two other in the
ballpark right.

Next, I will patch Chromium's sandbox [1] and try to get that working
inside a Debian VM. Getting Chromium right gets most of the Linux
desktops right; at least in the ballpark.

If the Chromium trial is successful (to be seen), the combined evidence
will have full end-to-end operating system coverage.

[1] https://chromium.googlesource.com/chromium/src.git/+/master/sandbox/linux/

Br, Jarkko

