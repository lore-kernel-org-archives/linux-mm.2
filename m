Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC737606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N1mQyBTv
Received: by kanga.kvack.org (Postfix)
	id D15B96B05B4; Thu,  3 Dec 2026 03:22:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEDDC6B05B5; Thu,  3 Dec 2026 03:22:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2B586B05B8; Thu,  3 Dec 2026 03:22:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 587446B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:22:43 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B8615C05E8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:22:42 +0000 (UTC)
X-FDA: 85501980564.07.3156B4B
Received: from mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	by imf06.hostedemail.com (Postfix) with ESMTP id 71BEF180003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:22:40 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=N1mQyBTv;
	spf=pass (imf06.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.135 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796286161;
	b=RE4U6HRfNvZN0bFw2VrnoLe+Yu8Hm9X52SshP+h4e+CTBOdgK5qhSlQIj33s9AMFATR0IF
	GagHv0IPaBhexi65WYNdQl3Mxgr5PhAJsr0YKtJ4xnh3I9yMIQ03UzF1oeYNv98AYbrPWq
	PuwnJID99NbTvTgO5GO+VCK/tT0Aaak=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796286161;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=srcgyxdUW89boBD4WFnW+ShrbpvnknpOmdGhyREwtPU=;
	b=BsjM7/A+fqW+FZbeBD5gjTMh2xRU32ye4gffjXNKHYDggoZaaGiCBMwUyloPb8zJ/dHG2w
	/JncFWhnu7FrKUHuF2DQ7HgKyb9hpC0pNiecMSMyOKI3jJf7aBbbgVGscL/Qij4aXqxWeB
	ODO856uVB17muCYjfGzZHHXnvVAwc8U=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=N1mQyBTv;
	spf=pass (imf06.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.135 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=56/PCWkOQEAcmieqULc7HUYeVgpfqRJByb/l32Ex6EA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796286159; v=1; x=1796890959;
 b=N1mQyBTvjZWS2Dsf+V3G4gg49SRWI51tCWugz4bhkEZVhEkiQ9TXp1OsupyAL8YLA6X35dKn
 EjQ5h9enW1ocMgQ31v4fxYEap7TsRb65uvP4Ypb0GrSpLqbkPpQJVdcbqf/F1bydv5aHbaYhEM8
 v2uwdZF9qCUXrf6NR7tBS/lg=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id aded27fe15cebb61;
	Thu, 03 Dec 2026 08:22:38 +0000
X-Mizu-Trace-ID: aded27fe15cebb61
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 16:22:31 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, kasong@tencent.com,
	qi.zheng@linux.dev, shakeel.butt@linux.dev,
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org,
	mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH 4/4] mm/mglru: stop counting isolation races as
 PGSCAN_SKIP in scan_folios()
Message-ID: <axEmxxavftIJfmyw@fedora>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
 <20261202062040.284330-1-baoquan.he@linux.dev>
 <CAGsJ_4yLoRA8LFfiA+rtH7TSMUSNcE6cz9t7ZayPcWUitmU6Fg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4yLoRA8LFfiA+rtH7TSMUSNcE6cz9t7ZayPcWUitmU6Fg@mail.gmail.com>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: xsbk1kfhgy7yoskznp5eqy3u5bb6r3oy
X-Rspamd-Queue-Id: 71BEF180003
X-HE-Tag: 1796286160-342705
X-HE-Meta: U2FsdGVkX19xRqu3ClXXEx3be5dkJtvxJVcaSyKaBISyPl+H4ROUhDmJTUg41IzbgDgmARZ523KbvMr3XW81QV79tZTWUgxg/qC42UKLNJIS7y4jDhILexaKRB8Cm/nvBmzfXwUTFtbFHOgVfdu/7As6Xgzn8H86YmfQHHssqYiMNjCmrePQtDRGftBCeZqA/bZM4Lz9DAcwh9xGku6rxysuBfiKaNSEJerRgrsMa2tCaxXbbzqtGceBT1vvdJRX7TpoTx1kdUZOWh26qZe5iiOpAEqRKDcHpOdXtHKqu0JKNOsuzXkmHe90mWLdSmOdv4YEhzdKPI6aNU0sG+7TDuStCMgLcSGaHHz7XUqOjN+G/ArkdBNG6y9RsKiDvQglASoKn8QiAOk4ZzzggCtIWllBUWdfcl+4g/6/PS/RJm8aaO3yUsXswIH20iEElhx+GXzP0X4vaIwlAM1nMyNmVOcWoaYw0qOO7d6ZqK4iuKMgwhIlytMbPEGI4lwKtsDEYRgecPiT2mJ5n8PC3uACjTYFhHm+ZX6B9dfToEobhqycAkOT2KapI8+S6n7rV6HB/87uWiL91iu8Pn89R+JCVwESEiDwP1Y5kE0Q+/D3tZqhiQemMCpsx0jMZhTl5upXihK3qEIQCxVdLVKfgIZ+/lChqML59F6vuDtZwT9oouzuu/hQ+zYJQFBvlo5Bbg39OHXI6joF/wRQndZ5q6fSvWo6LvjJ1EX+NDmThiU8EFA11+2fLRXdBCSGmE2rLdoOz50mYhTISXlnad9vqg69mIgcAIBjzpbYESLzQF6neQwmVsHtKRS51WK+AMMU1PNATfYhVNxxM2Tdfn9sw62ZPosPHgGTDpjNtckKNhrtISD3zLva29G1X2WHZfxkj7+JWV1ZW+5QzaXPXLP3O6EgoNURIGFToow2ETdVudwBzGBmAwllpI1+59z0rV4vGfbiQORpkxZkZdnbutb32cZ
 3+PC5bbA
 PHVDg6ZGbOdJHAeTX7hGpYD2YbTB8epyTZz7911ir55GAiXM2q/eF3qD1BPZhrgQIiExUmgg9rxFcQO0mEVko/2vdwzRoBwRJiHufF2ux3g+tpYjUocUEx3t3S3MfkZhYaveM6Ssj46otY1yf9DjzOrieLFcye/r3Roa+pMnCNJJvH3JY01c0I4rnkixZuE2Mp/oI/DMvPBOQU23DEQZTlMJW0bacxCoTyF+PgF9F1jpF5i/fF5Pp48bL6ogQl8Dj+K9H/ANVrH60WDCrnd0OZvazZWmIwqYLjPTpNbYBifkF0lmk4QGnnkKq1bGMH0834K9SASm3gz+qdpopa0nHpkb5gzgf7nokega4SXxhbqAMpKbbW6cJaricHS2KnstJzsxSKpX7jz1ffPh+CnYELTwvje+G4e9Nf7UcgBAw1t/laK+DMSDsOUysfeSeeANyaVHTQ/5K7TtTDGJrXb4ceJzB1WNPtKX4B18DN+5lfU0lrJ17h9NSXPeY6ZnIMePZQw23t8JYBwFvTjMJ+dRG8Oc1vM0uOSYuLNS/fT1yUEUTAUCNWJrYcgC5ZQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/02/26 at 05:22pm, Barry Song wrote:
> On Wed, Dec 2, 2026 at 2:20 PM Baoquan He <baoquan.he@linux.dev> wrote:
> >
> > From: Baoquan He <hebaoquan@kylinos.cn>
> >
> > scan_folios() counted pages it failed to isolate because of a race
> > (folio_try_get() or folio_test_clear_lru() failed) and reported them as
> > PGSCAN_SKIP and nr_skipped.
> >
> > PGSCAN_SKIP is for pages skipped because they sit in zones above the
> > reclaim target.  MGLRU only iterates zones at or below that target, so it
> > never has ineligible-zone pages at all; the only thing that fed
> > PGSCAN_SKIP here was isolation races, which misrepresents the counter.
> >
> 
> Yes, it doesn't seem particularly useful for MGLRU now, since we have
> separate lists for each zone, whereas CLRU uses
> (folio_zonenum(folio) > sc->reclaim_idx) to skip ineligible folios
> in a shared list.
> 
> > Rename skipped_zone to isolate_failed and drop the PGSCAN_SKIP
> > accounting.  nr_skipped is passed as 0: the field is kept so the event
> > still lines up with mm_vmscan_lru_isolate, and the races themselves are
> > transient, the folios go back to the generation list and are retried.
> 
> [...]
> 
> > @@ -4947,10 +4943,10 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
> >         mod_lruvec_state(lruvec, PGREFILL, sorted);
> >         mod_lruvec_state(lruvec, PGSCAN_ANON + type, isolated);
> >         trace_mm_vmscan_lru_isolate(sc, nr_to_scan,
> > -                                   scanned, skipped, isolated,
> > +                                   scanned, 0, isolated,
> 
> Maybe we could use this argument to trace isolate_failed instead of
> always setting it to 0? The tracepoint is still in mm-new and hasn't
> reached mainline yet, so we should still have time to get your change
> in?

Sounds like a good idea, I will try as suggested. Since Andrew asks
cleanup deferring, this one need be deferred either, right?

By the way, could you help check if this series is OK when it's
convenient to you? I believe it can bring efficiency improvement on
multi-NUMA nodes server, and even benefit small RAM system of one NUMA
node.

[PATCH v6 0/4] skip empty PUD subtrees during aging with a PUD-level Bloom filter

