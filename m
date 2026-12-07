Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEFC8606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=famTqs1I
Received: by kanga.kvack.org (Postfix)
	id A4C4F6B05B1; Sun,  6 Dec 2026 23:57:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FCB66B05B3; Sun,  6 Dec 2026 23:57:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C48C6B05B5; Sun,  6 Dec 2026 23:57:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 138C46B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:57:54 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A6BDFA08AF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:57:53 +0000 (UTC)
X-FDA: 85515979626.30.6E68E7C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 04D03A000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:57:51 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=famTqs1I;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796619472;
	b=QtLa2oU6sXI0gkPrk9bBHGYq1nu9jz7ROFNOq5yt5T0G66UDNtEV98Lr3vUURcdGOYKCPx
	GHQ25uM2rFPE/BchqCG/e534XQF7MGyNgAiEyyOpJNQ6KNRvhY8QlQo/bydRhtMP08fTR+
	P6y730Uv9P/bCkt2uXjH7m48zt7tfIo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796619472;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x2P9+Cx12hDzqB+LR8ANY9/f4d7/J/BL/Ti4Rpc8tIo=;
	b=MuQ1jwoB7EjSmeUERCF2W66fjA4QG5rrDQzsgVG+G3nVvClIbd4SJw4oBx3BRpAmsB87SH
	wmXt346mEaI8jmkzDrfDN0J0TTXmpoCJkgBDpPC2IHFZYd9PuEzd97bsLYErB6MuN9ZwQc
	i7lIQOuZ6iFABtzYnhjpog4yuowCuHc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=famTqs1I;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 23FBC40885;
	Mon,  7 Dec 2026 04:57:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 511B71F00936;
	Mon,  7 Dec 2026 04:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619471;
	bh=x2P9+Cx12hDzqB+LR8ANY9/f4d7/J/BL/Ti4Rpc8tIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=famTqs1IO8YTvAExaKEOJo+7Q2GwWvMkSrYRi4zgJBLJAizZK3xytmzdKKmTQojBb
	 YQXH6Na563OtteIEvgRqfsdxPSXBxADg5k+qXfTNYuW8TyIhxw9qL9UVeBO8ft7itB
	 Xrfu6NmC6q30X+C5uYe6CYkDaBz6hrpRvnPAMuYufD72AsetHFQMOfFp5qsp6BBIcn
	 Algdu/4Q24yY904FaNfSDIDe2xL7wL2aPHnfJmhVtL/dEu5JuTG8s7FFKhSNR8QCxv
	 6zomWbL6JiNK0wGl8t6eWQhB8Ivv0oLd9wr367lDF3HAvTnHawMBDNnTE8HQjenhD0
	 u927dUOn+TwfA==
Date: Mon, 7 Dec 2026 06:57:46 +0200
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
Message-ID: <axY8ysMsQHZkDbep@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
X-Stat-Signature: 7ufs5nr9qce1p77cen3eh9wby9xqzntg
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 04D03A000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796619471-188818
X-HE-Meta: U2FsdGVkX1+Wdwz3dc6QWxKApR8RLlGgvxlhGW7cVK2Rode6TYuPDZA9yJhB0UApfv2LextC8IEicTNFJt2dknuWzP6/Dn5GVuZgvqlfFsWbjmKos/iI6mLlYvG/YzsdNuni4gyHczBxmQLX2hpHBSFwF6eqJUhU989/MIbXmIf+5GkiGHqqTndhcM00NuBWDRmdqBou/zj0kwIAv7/AgT4luAM6cXEv+LOg++0xxwDpBmcEgUt7SUag7M6k7Lit7n8zJZ5qQsEoPKNs5UpKMcDglK8xE0wPiw5hZgw+67dVgb5I17D1hy0BziaRxKgpJ2T/Ut21uuH89kq0jabx/Jsk+cPlAYcey+zfy6pBS4HwG/wUHEtfsB56VAluY4RJvwLBdiH3kwDaacVYEukpFwhFDCIWifRPqUcmDzPbpFEoconeJhx7GqzRjVbNcwdard10KDXcSlxPuECj+eqfb5vOXwNcqQ/3qB+3FRfLl52sTQX+Fwerz5lnYUpL/n5zqnD+0o1+1JvqjQUjO0kSaOg6mMKIDmbS5Nf/0y3cPAWrBMrJLmusdUkOP9K8KBLcQB4zEMcIPcNNH60oRcOaxU1jeI8/0EMolnIP6lBVq3y68sc1PQw+XSy4MKpOPZu+CnukLOMWFRJ/lyvPmTTFRUmUOslePQAYzAQL5+CxjC/ydg62Kn8nsMAHB9C9Jme+UuK+I2DF+fCd8wWdWoEBoWtKVRm9ptB0dA/JuG5XFkxZfyAwAokqd/D25bwt4TEsY0GjtAjxRXPhG6Z0xbXJ99Ckj9a3Tzs4IHNOzmnFHU1Z7lBnl2yLU66nn9u4qfpmt6UKgVs/e6Iy/+ARYiSDUx8y6yTEJuM/Ixx0fVJtccFnF8eVGlnD686Z1xvj8Qh/dIMHTSnuFKGwHfHgieWB4ca/ef+QcnFnKYJYj2UIJ19g58N0TwguwAd8b9aOQ6vDjRdKgwdTbFl7AdsQLVE
 983Nt55z
 sFJsCs72ONx0768dz6uYRqCyEW2nlKl8/9n9QNgW6WphBoZSuM4zh4xUvZndm3k55AetEdRV8nfPAIpSV1hexVScZSaDBJoJx4IZRvHzz0wK8nP74YiSHicbYux/L2SyCWXACQBdc2O/bf/XgWt6h1rI9kg7CHaHLtpUqAppKzTB8bKhw/edndZHk3cu89zNJL4OwXzmQD8XPqdUQhuI93G8v5BlbxLug156IqOJ0ymP6TG+jBibR4DVXD08a+/vJjNSCmDWm3zJ8BjVirw7+ij8DpDKTVN5s7nb6UrQbd+i12EwboH1nanQxJtnP35o4anQbqN0ZOHnYuKLBUJscbViAbFwMg9f0ZD0vdkCTExWNQddSHCzJx7javbkCLHDBZdfS1LFdgt7DHbYwKaqf7vx4R2OyI76o20O7jWso391bLJBaytLt5M7xYtsNwSE1wls6l72GndchAKIYywUpPZQ6lxfv5aIQ3BrDS/zkPYFP1yG+6DJL0AAdkBX6D4ZeWql2F1kv7yCwyvM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:40:13AM +0200, Jarkko Sakkinen wrote:
> On runfd, bubblewrap assembled the mount tree from the outside with
> fsopen(), FSCONFIG_SET_RUNFD, fsmount() and MOVE_MOUNT_T_MNTNS. The trace
> shows no uid_map, setgroups or gid_map opens and no namespace setup child:
> one clone3(CLONE_INTO_RUNFD) creates bubblewrap's PID 1, then one fork
> runs the payload. This port still holds PID 1 behind a socket until the
> remaining mount operations finish. On stock, the runfd probe returned
> ENOSYS; one namespace setup child opened uid_map, setgroups and gid_map,
> issued legacy mount calls and pivoted twice, then forked the payload. The
> total child count was the same for this workload; what changed was where
> setup ran. This is a setup-path comparison, not a latency claim.

Generally speaking I've not considered anything related to latency or
performance overall (just saying for completeness). It's not even a
setup-path comparison really just pointing out the differences.

It'd be actually better to provide syscall traces of the both
Bubblewrap runs instead; or snippets of the runs. I think I'll
do that next time then this material is comparable instead of
compared.

Br, Jarkko

