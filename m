Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C3AA606A6A7
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxyVFh32
Received: by kanga.kvack.org (Postfix)
	id BA3A16B05B1; Mon, 21 Dec 2026 23:13:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B54C26B05B2; Mon, 21 Dec 2026 23:13:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A42DC6B05B3; Mon, 21 Dec 2026 23:13:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 732986B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:13:01 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F2B6BA1714
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:12:58 +0000 (UTC)
X-FDA: 85570298436.03.E4230E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 2A1EF40011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:12:57 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KxyVFh32;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797912777;
	b=Mf5f3dJLgumQpSYt7pDKzFtooW02JfSvhUvy8wkzjhrcReiyoIvdK10jmOTzHNrTkvtqZ6
	dMtNqwELosiL7QDSLwKbA0qla5PWjZO8XL90hB9/BS5GEpKF/ZzazhwNYi33UshJvue8kF
	Jff/lJhExSIjMAOqFpiHMRMlohQTgnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797912777;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W8bkbtaCHkoNcVqvWGesccyq1DZ/5w2ykZ2Y6GDwKrI=;
	b=KRXNFJD9fYYmEdkzlvjJ2zrCa13Pz/anJog8Yp2Nfq2kBFgvnIUl2+jf8m1LCOn7heoS3s
	Y5Mg2VhWOgTnGuvbWLpz/Tzz8y2GW28dTPEXyBner0DlKPZljc9xQpRFgs2ItPgXwz94iu
	QPQ+U9cDz7++fduX2yYdBthzGrCskGg=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KxyVFh32;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9AD9360DC5;
	Tue, 22 Dec 2026 04:12:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36C21F000D9;
	Tue, 22 Dec 2026 04:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797912776;
	bh=W8bkbtaCHkoNcVqvWGesccyq1DZ/5w2ykZ2Y6GDwKrI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KxyVFh32s4GYHYHp6ODogc0ot5urHOXf0isBt/BLOLqrBGysVpdqQigqT2FB4+u0I
	 3b+HQOeSMWx3NJf0mahiwcGnMxV07yG2nY2ziMeq7Bbj1fmxUCsT/Uol3L3Yoq5qNA
	 qPKYAJS3Rocftd1JjIIo4JXvs34xLrLB7F/2yV/EWZhWAd/1wz50+TgeO9+qxu40kn
	 tDzx2b3xvXuGQRQFlJPSt/LIF9nmti3vMI15zwCzDUIWvEuuDJ7LSlbfMH59QfxksC
	 gKG/GfdwxRaxubUfJPFIlI1cfa1BFgwDgufwLl9hKF6+4qLTubD7bn4dLAhyLdEXC8
	 eHQSyMzZnimbg==
Message-ID: <sashiko-outbox-283755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] memcg, writeback: decouple foreign writeback from
 mem_cgroup_css_free()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>, "Tejun Heo" <tj@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Michal
 Hocko" <mhocko@kernel.org>, "Jan Kara" <jack@suse.cz>, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261222111737.1276827-1-maxing.lan@bytedance.com>
References: <20261222111737.1276827-1-maxing.lan@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 04:12:55 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 2A1EF40011
X-Rspamd-Server: rspam03
X-Stat-Signature: qgj7uy6rwwggeaqr1o1zj5kxxff9tmux
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797912777-614334
X-HE-Meta: U2FsdGVkX18cviMFL4Uje/TbmJMx4cQM3OeKKls2NwY6KQkWgZl+GFT03KwhB/M959O249BIg6LMqX/kmtvyZs7zN/mKWNjxx3mjMuJpgzRK+TRRD35GPkfzI1XdXOM09/GezyNLz5+CxxEP39si+VwnMV8xRip4rVXCrqHFrgBlgJupjbWHF+Wv9bBKg4mNEbGFlvDk03Tc0I5taVywlKLfoTF/WrvRUFV7IQceFD8xKSmPVFMlXiUifYz/nuwHCdIQw8FQ/FqL/hQukixF5/OY/LcbW9l5o+1Q4yRjgzU1r96Kje1MaqbqIVGFBdxzTXkGrIGWMnNxLs5m5hUjQFaA4LJgrjiRX/gY8kLtdzeyit9WLNBOGf9nt29IgJTwDUdrItgB8c55Au/kmPZOF6+zY/pw6mbvGheU7zokdBv1rlk1ow6DEApxhqtGIhxOIGk0sSzi48OfCu63dai0XupwkeJeyEi2IDuzv7c4dyo3j1XVUqDhPwx366dHdU3Duwgr+mw6kVagzRiY3MIvxHFHm+9IFLNV5lI+H9DOqZtGCinP5fA9y5Tmd5JNemXOl9YXzB/fQENB/CvJQjgUbcqGGOyA7a3GhjkmAFA56yMSK4DDeN4niUjkCJczzgaCuw6f+huosqKnQumbBmJGc7A1FRJiBjBs8ks/6gI5YpgPaDU57B2gA8U/G1Oe0YeBTjIZ1VpuvOG1m1Nt8JzfSAZFatl6qh6SGfXeaevvW4fj5LhmIrIUi9egWAN/D5D7qnzpsM6fxnxh3ATsPHQsFRzP1lzsat3dvfZxYiV4LruXRAgpdkbCudkyEEd25HJi6zCCZCkkKfV4YmPNe3vRsJ/PlM/F+L2Pf+7Uw0gz7SSC7+2Fzk2NMMAnpVsqxvzCotQqHhZj/6kylVQPFDWs3F0E0EB1tw/Iyy+t4JdZGw1OIQN461Njd65NcM8rTBozmyYdZEcClMYWqfzjO1l
 2w2LLpyc
 f/fTSURNE+5TTx1Ul7WuzKSFatuMdLT97i2i5a6OYafKoKzuxerwV5eXOamJNH8TVeY7LCwu3pPlKDGkSNPNQ8ueCe5JEPZsJrB6nMt2BTF8klAVLhi/y2jANMeqLYQa5vfYHFsDHmqe4790B9R3+pubwacYEwVbwxN68j2JbQpqVMmBMsuNTFCsQwjO4TnSuAapspN7Vo2+bAP8at2YUHPb2juywtB5plPlOccMgd55Xpz5zbS4nYWvJuuLAwRQ3Or99sbjYflwO1DWy0Qpxlzjo4SzQHqul2OX2wndAfE+ky7BeJp9elrmIG+ob2rR+0HqNUc04yl8aMOkhpmxBaUPuKVH2TP6PQUwBwrdbAdK+caY3Z4OL4gsiRzyhCRqiAeDh0oodQ108OvA2z517VLdPAtcoKtqkF1BuVGoGtgx4LbcRrZbbAu3TUaZx/2v9ZtpDoSr7is55adwL3DQkivPzLdipVZGKmABVdWRYdbF86Rkk9QnZQb7WJ9Xxn/McRmnocmh2kE8BFItECEmL06ydoLayGBdfCdkv3aaZ2+6MhKYiXqS6ayKqMqZmhTamAhkpco52Is5ECmClFqfmOQm7hpQzO8V6mtzpBdSe4q8G53I6FLQ3nZXzd/OE9NSYJzzKM0WyCp9YXdbU6IefnR3nYvjii2hnasgL2o+FhLK4WlxjhySlPSoK0Th4Oyyxzlk2KD1ywH1fkh17EBR80fUxym8Abu6qWno3zDsC5jVWxBibHolPy53WylzcBWZpyWouaGBhrJPn0fodQwThcr4O1Hc39zPxLJxhRBywrO+NX1zzCdEMHMx7lehPwIdnmtHL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm, writeback: unbounded foreign flush queueing bypasses
  memory.max
--

commit bb6a930eabcfdc46f568ca1ac539f5513841879e
Author: Xing Ma <maxing.lan@bytedance.com>

memcg, writeback: decouple foreign writeback from mem_cgroup_css_free()

This commit replaces the embedded wb_completion in struct memcg_cgwb_frn
with a lazily allocated, self-freeing heap object so mem_cgroup_css_free()
can drop its reference via wb_completion_put() instead of blocking in
wb_wait_for_completion().

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index d2f747b0c5614..8dc5488ffb6b8 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -4556,8 +4582,9 @@ static void mem_cgroup_css_free(struct cgroup_subsy=
s_state *css)
>  	int __maybe_unused i;
> =20
>  #ifdef CONFIG_CGROUP_WRITEBACK
> +	/* No concurrent writers remain after css release and call_rcu(). */
>  	for (i =3D 0; i < MEMCG_CGWB_FRN_CNT; i++)
> -		wb_wait_for_completion(&memcg->cgwb_frn[i].done, NULL);
> +		wb_completion_put(memcg->cgwb_frn[i].done);
>  #endif

[Severity: High]
Can dropping the wait here allow unbounded accumulation of unaccounted
wb_completion and wb_writeback_work objects on a stalled target
wb->work_list, bypassing parent memory.max?

Previously, blocking in wb_wait_for_completion() kept the dying memcg's
GFP_KERNEL_ACCOUNT allocations charged to parent memory.max while foreign
flushes were in flight, bounding queued works via mem_cgroup_alloc().

With wb_completion_put(), mem_cgroup_css_free() immediately frees the memcg
and refunds those charges, while the GFP_NOWAIT wb_completion (allocated in
memcg_cgwb_frn_get_done()) and wb_writeback_work (in cgroup_writeback_by_id=
())
objects stay queued on wb->work_list with no __GFP_ACCOUNT or queue cap.

An unprivileged user with a delegated cgroup v2 subtree can throttle a targ=
et
child via io.max and loop mkdir, foreign dirtying, file truncation, and rmd=
ir;
cgroup.max.descendants does not cap dying cgroups because
cgroup_destroy_locked() decrements nr_descendants on rmdir.

This can grow wb->work_list without bound outside memory.max, exhausting ho=
st
slab memory to trigger OOM and starving subsequent WB_SYNC_ALL works such as
sync or umount.

Capping or coalescing in-flight WB_REASON_FOREIGN_FLUSH works per target
bdi_writeback would bound the queue without reintroducing the cgroup_free_wq
stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111737.1276=
827-1-maxing.lan@bytedance.com?part=3D1

