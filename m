Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 705C9606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jo04Fjon
Received: by kanga.kvack.org (Postfix)
	id 7C4A56B061F; Tue,  8 Dec 2026 09:56:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79BE36B0620; Tue,  8 Dec 2026 09:56:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68A266B0621; Tue,  8 Dec 2026 09:56:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3C81A6B061F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:56:32 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7E5CBC0C7B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:31 +0000 (UTC)
X-FDA: 85521116982.07.9769AC5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id CED9640013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:29 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jo04Fjon;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741790;
	b=YdEj9J6B87I/O7MhbiTvPQrFMluKG0alKmO7G5VGHufxmpZ6+dtOqVf/QdQgERAjH+PJh5
	7Q5P4L7XaTxgCj0T9QSnsmsPdZJnAn3W9o2VEPc9mCWjB8GLfdgd0Ew5fMED5kFPVxWw/T
	AyxdtQ0ugyyL14V4tPrasfxsi6Ji3+I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741790;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tCBmxoQr1mep4i87hTRC3bOMmOjOvkJ0WrItBt4mGl4=;
	b=iylACqB0/dECsYivpO1x+VawrEVyOZAMLYZwxNABe4KubMzDWgq8fD8HmxuHmJT12XBzyH
	K9jnsDOEN6sLtFpc+HFtOyhBkCTKcg3Tc5B759T9qGAp8NcXmVOd7RcXTc/UGZ8VLDpCaQ
	v83aH/EiFxlWkJbvo3xBMCMWMmBWNG4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jo04Fjon;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31C9240700;
	Tue,  8 Dec 2026 14:56:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFDDB1F0092B;
	Tue,  8 Dec 2026 14:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741789;
	bh=tCBmxoQr1mep4i87hTRC3bOMmOjOvkJ0WrItBt4mGl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jo04FjonkAgcc/4v/cq9l3yc7z44jycq1IXb74hIw9VZbWwwjw+PdGYjwtsLyksdt
	 dw0M6IAeLwp/u+2rV6NczF7W1dFUR7bTztThvZyroal/lyc8ruQX7NHZB0JGJrDus8
	 4DG2zhYxehcLZaLB69hqM+D2qwYkeGCld0SSAjTpe+Uw7k1tQ550eNf7JLTkE821c6
	 6sBf4COCxEvtqX54GJPm2mD33oxtwI0SQlsnbPBk3ehKvw9UvugEFReALBW3FA3jpH
	 VFZVXOa+yle2BmpDyTA1+ikKIjXWeJTqDy80pRlJyzuLU2MYd6F75bpppI/MwC4yDa
	 o0sBkEHMmkUhw==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Tue,  8 Dec 2026 06:56:21 -0800
Message-ID: <20261208145621.94875-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2428efea-59d9-4801-abee-a1d3cda6a354@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: CED9640013
X-Stat-Signature: edjcyutnwme6e8mcimcic7mudbkuwys3
X-Rspam-User:
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796741789-158557
X-HE-Meta: U2FsdGVkX18aDyeyTN4Oo3Alwo/5dgNGPNnseBCx3gkBTjqvO50z8qzis4/JgGxgkOXPjqBHG/mBNk6Q+jqOhKdBDpUQ6v62dn4Dg5vZi2kRb511I/h50A7Kwr7UTX+mQJZiL2/S+8goGChBM0IJcKBbrzroaL8MS00YmE0jgm4JwWSdtzf4was/s1nV1OCiuVG34Mc7P7BS6JI3934Jg5Cw4Bbr9ebbqN5rUYl/Wu1y/QnkqBSiZejvcw2SZNwbjfIGccmie5quW1JiM1QooxMXh7hoIMHnXmdNnXZXL61gHX+3PLHVrFL2PovXXZHx5wm1HRdZHiRx1jbayhS/M9Llb+kyT6IZZHhLCy91ojYsVRdFQS3qGj/AAJzEkLDpB5q+5c8ublSR4QuVyXfBKk8thSd/qVdppnn2/whTGq/tCf5Hl//8CWpuLwF87O2QSK0URezzVgKmO1ACJT1wj33KpvprOAYuU2RLYbwq0OKNPnyPJ+vFls2ACaN/PPXd5/AKYtQqWeMImUTBPK+r8JuhqyJibUgOVEHsRoskjFNIeS022xLC5rIgMD3pokseP9XkaL5ay8M5b9vKVXBph2QS5deVGkesjIDZqgwi0xyOEnikpkcVTFvRwm9kAxrDIraib42w0oHJyjg0r9o8IdsA4YbwKSxvOcYNPLN3tjOkCk1H1kcGU0NN/FIX4uuJ/42J63mpONS/NJyF9vwNAc3wW+GtEYPESJYWVTdgXJzlk1wyl49VluVP3pY65ZmgnmAFxvGq9EERMyu6+XlpdYJfpMowhS7YLX2cd7NfbL4+dxaaGP7nfleoFJvEfeqEiBvQfnPOxi+Jed5mg+AgU/BK+mysQxjPf4IzJrvecj7wruMc1AG0Wxzp3Z/Wwq4mN6CCufuWOT86cvr3961BWC/nAilbdlidEsQ1NrEkFJlBd102C/byVOKEWpg4EOBHFVZfkopNgTz+8vPx49u
 I9KLiu2w
 W0NnGHAlfNO7+TsqgO517PxH5le5UH8+XJrtHrR2uQiywXVDwQuzmgNUVYi9SwcBjMOuP9KFLP0dIMpJ/iKnDGVQ66T0jEEc3Gez/u/oZlhzybAHMHJarDpD9bbCzWkzUes7SH8XgnhlkqOTo1W2GChv5QTLqenUae90i4IdUHrX1DgQTCoZ56cD6Jtl+F3MzAQlC3o+n5yRnC2y0rxWdlcABKw/0EIHpLk7X41l7cVrkBmDNPk3zv8dfEYylKTpJDlxOkFiqTIe/SoQGppZHAo/ItkzaqjKoSYONyKkOTit+kuQXyYIFRBgMs9lcJTZnHlYlw5p8I6bNes1W/6VyOTN71KxgyMHZlDw+ecPA0all7SvnZ8l3Z7eyVALIiA6Nv2nUngrK18cPOj2b9QGpy7e9EboEyCPFcjknrLg+lcEa5JrFvJ8FIwvOYY9XQhT6ZtlAQzNCDyfc0vJHaFxJWL6BMVhUsl9zt5i9Tb118LOqEdxL3kw+yDH3JCW6/7IClA1g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 15:09:46 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi sashiko,
> 
> Thanks for the review.  My thoughts on the three points below.
> 
> On Tue, Dec 8 2026 at 2:41:38 AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [Medium] selftests/damon: pass_wss_estimation() masks crashes and
> >   prior fails as skip
> > - [Low] selftests/damon: pass_wss_estimation() swallows kdamonds.stop()
> >   failure
> > - [Low] selftests/damon: 40-snapshot skip check breaks stable backport
> >   to b5906f5f7359
> [...]
> > 
> > [Severity: Low]
> > Will backporting this to stable trees without 57525e596bdb
> > ("selftests/damon/wss_estimation: ensure number of collected wss") cause
> > passing test runs to skip unconditionally?
> 
> Thanks for pointing it out.  The 40-snapshot invariant and the repeat
> mode came with 57525e596bdb, so I'll retarget Fixes: to it in v3.

But the Out of index access crash can happen before 57525e596bdb, right?  I
think the original Fixes: is correct.  If needed, we could help backporting.

> 
> [...]
> 
> > [Severity: Medium]
> > Should an early exit from repeat-mode access_memory fail the test rather
> > than skip it?
> 
> I would like to keep the skip here, unless SJ prefers otherwise.  As he
> pointed out on v1 [1], an early exit of the target does not mean DAMON
> is broken, and he suggested skipping when fewer than 40 snapshots were
> collected.  It is true that access_memory in repeat mode never exits on
> its own, so an early exit is most likely an environment issue such as an
> OOM kill rather than a DAMON failure, and reporting it as a test failure
> would be misleading.

I agree.

> 
> > In repeat mode, access_memory loops forever and never exits normally, so
> > collecting fewer than 40 snapshots only happens on abnormal termination
> > (such as an out-of-memory kill or a crash) rather than a missing
> > prerequisite.  Exiting with ksft_skip here also masks earlier failures
> > in main(): if estimation fails for 10 through 80 MiB and access_memory
> > dies at 160 MiB, the whole test is reported as skipped instead of
> > failed.
> 
> The masking of earlier failures in main() is a fair point.  I see it as
> a design question rather than a bug, though: main() only fails when
> every working set size fails, so a skip after earlier sizes have failed
> does hide that.  I kept the skip as SJ suggested on v1, but I would
> rather leave this to him.  I can make pass_wss_estimation() return a
> third state so that main() can still fail in that case, if he thinks it
> is worth it.

We are testing DAMON, not access_memory.  I think skip is correct.

> 
> > [Severity: Low]
> > Does the early-exit path swallow a kdamonds.stop() failure by still
> > exiting with ksft_skip?
> > 
> > Stopping an already-stopped kdamond succeeds in
> > damon_sysfs_turn_damon_off(), so a non-None error from kdamonds.stop()
> > indicates a real failure.  Moving the len(wss_collected) < 40 check
> > below proc.terminate() and the existing kdamonds.stop() check avoids
> > both hiding stop errors and duplicating the cleanup code.
> 
> Agreed.  I'll move the len(wss_collected) < 40 check below
> proc.terminate() and the existing kdamonds.stop() check, so a stop error
> is still reported as a failure and the cleanup is not duplicated.

Sounds good.  Looking forward to the next revision.

> 
> [1] https://lore.kernel.org/all/20261206185248.86941-1-sj@kernel.org/
> 
> Thanks,
> Enze
> 


Thanks,
SJ

