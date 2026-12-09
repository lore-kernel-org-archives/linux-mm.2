Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D33CD606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UvrCcYFk
Received: by kanga.kvack.org (Postfix)
	id D09796B05B4; Tue,  8 Dec 2026 21:25:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDCDE6B05B9; Tue,  8 Dec 2026 21:25:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C197D6B05BA; Tue,  8 Dec 2026 21:25:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9B6566B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:25:22 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 824911A02B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:25:20 +0000 (UTC)
X-FDA: 85522852800.09.EB61F07
Received: from mta0.migadu.com (out-233.mta0.migadu.com [91.218.175.233])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7A838100007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:25:18 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UvrCcYFk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796783118;
	b=BiEALGKnG1SHxCur5UiXOoSepN9PMxhT8M4ek67CB1xLGA+kwPvjGMqi9OmXkm4JUIaQgT
	lTPSx/9r4vwj9NZkNcogZxq6sf3X4KNx9s4cCkZgW+QIzC+IuEwy0scI+ZxTTHq9sdXGgz
	vkqxyezPEtMh1uRA5flPFxI7H1a0tA8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796783118;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9O+QeWvr8x3E4uKYNVkRLuKp35yvITAWldzcFnxa/a8=;
	b=cw4eW4VGfEftFoRofRIZJ35za/sT0tW5GMPQyyEXSSaPiswgVweTpwBVMV81dvPk+xgs3f
	Tznom6o38wnDMfb9HxrlMB/iXO2qAberVad9IB/e47DnJ6L/3aOdcXd2c0v7fa6DgRcJDF
	nSp2shE2BJxiUDwrIWYXqbXIf4hpVbY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UvrCcYFk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=sTBSu4ezkJtjMyaDcQeLo7rQRd0QA3WSWiZg/jqkPNE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783117; v=1; x=1797387917;
 b=UvrCcYFkVqR3SavJ0/FXTx+iE3JuEg6HIDAwINW6TL58moHPWlMMryKYaRoyoEQsPKOM9FcO
 NCpRBIiuStb3KhzkpRJVSeyYYeNpj4xA2KtWOsR2t+85d0ST47NIN/kbfvIWtZGclDpBpPj0lOl
 4wbERJjMnRIafKmPw1KGOEnE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 249bbf468ab6977d;
	Wed, 09 Dec 2026 02:25:13 +0000
X-Mizu-Trace-ID: 249bbf468ab6977d
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
Date: Wed, 9 Dec 2026 10:24:46 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <5E222167-E363-4846-9AB2-A5AE08A98987@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: omea1xeb3ryyd5eh9zczj3yukk53eu45
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7A838100007
X-HE-Tag: 1796783118-284785
X-HE-Meta: U2FsdGVkX19Ijv7Hy0hyrVid3XrtG7bIXpMr3VTJNgAT70qmbRH8e9XtJ1Ux54OXsCoiRyUGUH742Nd3Ffb/W3qFw0wUJSB/K/ASj6fyp3sYm8peeey/xuaM8FKVRUoYvGHJnvzzmaB4A8iPAzgSYFySuOEiAcZDVU9YOSiLOTZu6ARxODBunhN1ILRcqRCxcRWhN/hNODwDulQqc0GuC2mtx7ViYsB9amyYiJFWDpuQzW9teP93asQVJI58/RzQK/JXZ+GJM4hHljcgiojW6DQIFSctickDAL4sSom/NMHqmvPzNPZNBP6gObhsfM0zSGOzGnL6pbEylEj6aGVyNdnfr5i2exAidDJm/na/+HKhrKxZTxiKYWlg+ERwSUTEf6LW1k0Mcz8EbsQXHhTOHGA1RhMEaOxNxpnD6mR53KfRT6pXe10iRxWQb8jvSetS33StGqTLQKpplsZt7BAs34IZ/dEeQJDFYU/p1Eq4xG1ptDOfnl/bn9ImqovX0Tnn1F6JQJ3A6EIGjIWjkiGFuC6csYjfUcKtNBEuoJB4YcYTZyblbJmHTHgAQF2assN4/86pNuyF6jp69FDAy/lDfET4w8cZiVa1lLPpnonhsYGJaLppQOyXnR8cfk8O6rVYjy9jAUfVjAH6a4g99pDj+++oPtY8rDBR/fiuZxlelUW4Ahq14LJqyk9apkyglwwrI8HY9YcEHiq74orMsTOpsVahdF7idfo7elwVSm+j+4aCQgirEKqQux9Z8YNWeuKV2tkGI1px4AZIMeCHWrdX7+w/54258GuiC69olWlq4ukkFY7zSHJ8/KMFOfya81nbvhhNnsJ/78FY4XWCDdE5jkOhsvbSjfKTFJMh33u8RO6g17hZkoZ9UAX5cgttCA5EaVu+gIgzgtPLZvDYVSGLMHaaceh+F2MZi4/Q+9JTFsoLIhDiDWr26uCI+Y0Uj/1A8z+DgqNmeLs+3yLIFDo
 Cz7HwuQS
 KN/cl4auuQxHp+CSHaO8MYxa7/4isU4l9dkbqszYM+w9/jQ4UK9ZISjkwN6GKEhz4YzaUNAL1utOuamzc8s7eH47BBwBflNkjxTcfhaoYXrmxKZVpNy5Ae+0wiwXhlvbERNZtBOpHnKZfYSiA3s/pr5MWjArMDgujVxKqsnas93CSjJjX1hSXqiS8N1L/odioCkxbUees0raYO70g2MNNnyRp4zY447D3VIvjOFTomeNpkVtDMU/9VCOmOJwPkykb7GAS2SCy+LpZ8AX5XR6CIrBXc/7smKbZl7YMTQyMWCXo1BPJArbw3bAwSLeDLiZbalJ1eC6gCD0DznjOjPPxPpA3dhREORKtCp1qWxyeXq4U+hSCbzVjx7+rzud+NPAD8dweYkZlnr62kCvSjmL0fHaP/aoxaZsysxZb0cb/sSh52GUvMpeykBsRAUhTDdVAyjrxbgT32sDi2NBEs1AlFipT9EZwLMHjjwFdz8uTb1xz0OlJJCmgmExs/NcqemWQPExr91166xNCoI563TgPQ+6sRse5lx73JFFYkcik3oR6811MWmDW5SUw1cX6921/vBFOpJ0To6SyD21w01TE0WjOPl9FRjpCr77h5AtmExInvHNFH2EdpjrTF8LU6Zay9sLU0omcoKHWKd6kBargy8wsxw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 9, 2026, at 09:10, Chris Down <chris@chrisdown.name> wrote:
> 
> A kmem page that is freed with put_page(), such as a pipe buffer, is
> uncharged by mem_cgroup_uncharge() in __folio_put().
> 
> uncharge_folio() has a branch of its own for such pages, and
> uncharge_batch() then uncharges the page counters directly from the
> current point to the root of the hierarchy, whereas other kmem pages are
> uncharged through the (much more efficient) per-CPU charge stock. By
> comparison in our case put_page() uncharges one folio at a time (so
> there's nothing to batch), and tasks in the same cgroup unhelpfully
> contend counters on each page being freed.
> 
> Let's improve this by handing kmem folios to
> __memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.
> 
> A couple of things worth noting:
> 
> 1. These pages no longer count as cgroup v1 page events or call
>   memcg1_oom_recover() when they are uncharged. But that said, no other
>   kmem or slab uncharge does that anyway, so...
> 2. The root's counters are also no longer uncharged for a page whose
>   objcg was reparented to the root, which is how every other kmem
>   uncharge behaved previously anyway.
> 
> Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
> pipe with write() and emptying it with read() in a four level deep
> cgroup (numbers in MiB/s):
> 
>                              before  after  root cgroup
>    64K pipe, 1 task            8800   9526        11011
>    1M pipe, 1 task             7052   7758         8527
>    64K pipe, 4 tasks           5999   9597
>    1M pipe, 4 tasks            4822   7426
> 
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


