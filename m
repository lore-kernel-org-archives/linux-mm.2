Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 668CB606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 10:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MietCQ3s
Received: by kanga.kvack.org (Postfix)
	id F04CA6B05B4; Sat,  2 Jan 2027 05:13:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDD946B05B5; Sat,  2 Jan 2027 05:13:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E19EF6B05B6; Sat,  2 Jan 2027 05:13:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B9AB06B05B4
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 05:13:36 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9BD7D120531
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 10:13:34 +0000 (UTC)
X-FDA: 85611123948.28.890DC21
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id D949A40003
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 10:13:32 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MietCQ3s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798884813;
	b=eVocVKymEE/ruFkT0EeBbE+Jv6lYY5V+GhkmrXxyn5EqImP88xAdKpoKvQd6upZQq4JeQ5
	cLxEKK9S8Yslrw1iFJqMSpxzPLXhdIJrZdzYmcAPcs50Z3VzjbLqeAaih6zmloyThEupgo
	2cV556EAJDTIw3hNaaK1DnbATcXM9RM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798884813;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iMQSuC+srLIKsyOnjIxpQzy76rw2qUSAFZUPbr/U/uE=;
	b=sbt7fWyDq2GJ556HpAFdOVyjaLa7FQRPDn28KJDuaq8mtXRGVB2OIV91oQIniUUyt5c2QY
	qsU6vROc/bOIVXSgEVrYq4PmWiuk6mikHqe9M2k+mfb4rDz9xSUREma6Blkvk7Op8S3xU6
	GOfXbVg6Kdt2TkMqJ5Ckwja1OjhdiFI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MietCQ3s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 06E4E60E8E;
	Sat,  2 Jan 2027 10:13:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 188E31F000C4;
	Sat,  2 Jan 2027 10:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884811;
	bh=iMQSuC+srLIKsyOnjIxpQzy76rw2qUSAFZUPbr/U/uE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MietCQ3sYPu0Bq2o9nQKREneyF6PIeGZ1eymyqDrc/aj0R2C9+ha684xk3y6Magmr
	 pB6DIIKVxXNKU53ZP8auHBBx9Zp8ZGgLa8hRLZzhQ54oFAqrR0OTVSNoOpGr+ihNLv
	 R3eyvgyNM/C2lF4BpzE2KWmBkXbLiOLZFks6JYMXID/d34Tsiwt6zT0AyL49saNyEJ
	 sAbF1KhPdjzyDi2LtajmA6CoPZ0h/ZnKFg2dTMPpwP0GGdFA4L3sM1rmF2EySeAtwQ
	 vWYkbKQa1OnY/x0dAJ4eoUUtv6Q6A5opYsubO0b0+8MLwOaDKprc0IafisezUyMxHs
	 6Q4nh3czZoqZg==
Message-ID: <sashiko-outbox-295302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/khugepaged: fix bufferless folio left behind on
 collapse rollback
Reply-To: sashiko-reviews@lists.linux.dev
To: Jelasin <captainai@foxmail.com>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Jan Kara" <jack@suse.cz>, linux-ext4@vger.kernel.org, "Pedro
 Falcato" <pfalcato@suse.de>, tytso@mit.edu
In-Reply-To: <tencent_B0B9599744017303A1706652EA3613ED6709@qq.com>
References: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
 <sashiko-outbox-293872@kernel.org>
 <tencent_B0B9599744017303A1706652EA3613ED6709@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:13:30 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 144xp8hsbbq41jbf3fie3kpdbb81jbwx
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D949A40003
X-HE-Tag: 1798884812-120170
X-HE-Meta: U2FsdGVkX1+6/X7aS2EfTbZ2zZKYjJVCYYTjE0o7EtEaXaTDSiEuCH1Z0d+Pwqo9cxsHPp0fv6gqwLdjHHmJI7xP0bs1ydooumDs59c1NBoe95lqOBWOVkixuTGIan4XA6NVlZwWLDSzNww7q2Iq5ZV5aTJnsyQmcFW36IR53M2/p6Yde0IIMV1d9hzbk13/vuan8F9w/T9ZuBwjDAqhj4vslDK5lsg+JmHqgR7XsDG2kdo9QJtc6zwEmoL2Cn9joxA1U1XAkvHuEIDhBtJ9UmCxcHzDqBdjpsZPYBxXYXwQVg48e/WR6Te0rek113+xc0qI9e6zIMG3RnYymKV0wnHLTZ3asFpZZM5nanfSB7FFH7X8hwAlyvwuAfvrL7+pxv8I44f2QXDrS+kWxCXtEjTjNB0FnLmopapRRT/sDxq20nRe2cfEhbg70E+PbdcxHx3/xyljOSuaZM0o599Mml7rW1vTExlzq1zbP2xI00K7RLN/1rDptW6G1YIq/5iwsqS8ZZEVYtlh2OEJ+GnvfbKxqcHEmwTIq7V4Blr/hHJacKxm6XSzHuUwBkQkOknD9f5YD5WTxF9V/zRqTmGCn0PQ+4WSyVpHjObXWtCbWbx8ulfeB73Fg3kZ6ZW4PlFv5pJFeY109kqmJjisy69C9vUC/e8BbFTdXzJ0gnXhhbeq02X0ygU1QZUcBb6MrvPhn8qvqINlMN7th0oBPW1SWhffXakHEkU0Th3967LGkEJSEZOLk5N734bZx6Inuk/ynxj9CZKx92gXkZZ+oP5pECe7IuBLdSqkgDwL4JPFkPb3pGhbtppi7NnMzC5HnUC1MFPeQ2q4CyYw6gdg6Pi71WhgbPxyxBhfdQwTI2gHhIPFN/Poro4ZF+O7RrrJ7bsdGddzRl0AmQSlrW47Fh2tUzml5IzgsL9IXPI7pl0oP4xTVzEW5kMgrJ535x9tvRH1XKM7io469TJoKidSYZ1
 FdxlXHyS
 YDzQ2Gl4GJqes4cDBUblskwxaxwDL9IH29SDcRnthQjV5hkRhftHRVoUxoH9WirYnp5JlFlKUnAHI59nmtUEOTez3nIfwXmEG6zi6H2aDBfy2x0cuQpZG3AHkFMPpx9ss4JyFRafi7+Ca7ONNIXpxTkIOuNr2VgQ/hnaiBr9I947zYgfkRF/vCgqEdrGnDUNjaQ3k+TvBOIFLYp4RZHXOu39XrRvrxtx/e8MaFEFwrYQ7Jhze7B1+xs9CuN0KoVGWO28yquXcp0kwZ61/ugCPRlT/v3CvF9YwGOADfJAQVsDBpXYwpGRAjo5BxXa9WctcdsmIgJG7LtLQ6A07532SJhdvzPweMtOXr9+cI6xPzGXhj8zuX2y1aKsJ5+yl5Edgh5VMmPOIdUeC9PPEBUZ7r6ivbw2Ey1Zb5E/6LbwZCvnKrOLHazoFm0hbPHqa+twQ6ml4VqMTU44+DX8RwxQVI5RzgSk+x0v/MORAgJTrYywsqUz7hTovFII93MDBirv1TUtpbd6y4/LV+1b1WK09dsHI2A291FD4ZqIh+JleOSux9IGfPkghvv2lnpZr3yqdOoLISdD7tmxUGXxRyGvC9he6OrU/MBtqKT09jS+hUMsnFiE/Vu6H7t3RwUosnzCh0A6rF+EvagnDbuXqegqeDpIr9CfeWPmWWGf0fOWcHqcKKA3WMDz7vdKX3Ovk/ANbToDCFvU3gtpR1jN6B8NWWtqmBvi0m1n5PfjcrLv80oQc1Iec3VF/TMRl9Kez9aCS+8Hb1kgdWPwzs/Bc8g7WtdGn/oZkjw8rrEQDFbL2i1fGuOMIR7bniVozBoIiKvHlogk+ds1BW9nysXGjffShnarO9c7V9MCb1A+sev2Td0XV8LCe0lEwwAESInEsjlKaShu3ii0gfUA8upU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: collapse_file() misses dirty re-check after post-release
  refcount check
- [Medium] mm: collapse_file() doubles mapping xa_lock_irq cycles per
  private folio
- [Low] mm: collapse_file() omits PG_private_2 refcount in pre-release
  check
--

commit 0c550430cd8690269109f78ac63effe008613618
Author: Jelasin <captainai@foxmail.com>

mm/khugepaged: fix bufferless folio left behind on collapse rollback

This commit moves filemap_release_folio() in collapse_file() after
try_to_unmap(), the refcount check, and the dirty check so that
buffer_heads are not stripped from folios that are later rolled back.  It
also guards the release call with folio_needs_release() and re-checks the
folio refcount and private state afterward.

> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 964f78c3856ba..e65ed47550e53 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c

[ ... ]

> @@ -2431,13 +2425,17 @@ static enum scan_result collapse_file(struct mm_s=
truct *mm, unsigned long addr,
>  		 *  - we hold a pin on it;
>  		 *  - nr_pages reference from page cache;
>  		 *  - one from lru_isolate_folio;
> +		 * In addition, private data attached to the folio (e.g.,
> +		 * buffer_heads) holds one reference.
>  		 * If those are the only references, then any new usage
>  		 * of the folio will have to fetch it from the page
>  		 * cache. That requires locking the folio to handle
>  		 * truncate, so any new usage will be blocked until we
>  		 * unlock folio after collapse/during rollback.
>  		 */
> -		if (folio_ref_count(folio) !=3D 2 + folio_nr_pages(folio)) {
> +		if (folio_ref_count(folio) !=3D
> +		    2 + folio_nr_pages(folio) +
> +		    folio_has_attached_private(folio)) {
>  			result =3D SCAN_PAGE_COUNT;
>  			xas_unlock_irq(&xas);
>  			folio_putback_lru(folio);

[Severity: Low]
Does this refcount check reject folios with PG_private_2 set?

folio_start_private_2() takes an extra reference on the folio (used by NFS
fscache copy-to-cache), which folio_has_attached_private() does not account
for.  Previously, filemap_release_folio() ran first and waited for
PG_private_2 via folio_wait_private_2(), whereas now these folios fail with
SCAN_PAGE_COUNT before reaching filemap_release_folio().

The post-release check below also tests folio_has_attached_private()
instead of folio_has_private().

[ ... ]

> @@ -2465,6 +2463,47 @@ static enum scan_result collapse_file(struct mm_st=
ruct *mm, unsigned long addr,
>  			goto out_unlock;
>  		}
> =20
> +		/*
> +		 * Release filesystem private data (e.g., buffer_heads) only
> +		 * after verifying that the folio is unmapped and has no
> +		 * unexpected references. filemap_release_folio() may drop
> +		 * buffer_heads and clear the folio dirty bit, which is not
> +		 * reversible; doing that before try_to_unmap() and the
> +		 * refcount check can leave a bufferless folio in the page
> +		 * cache if we later have to roll back.
> +		 *
> +		 * Avoid bouncing xa_lock when there is nothing to release
> +		 * (e.g., shmem folios and file folios without private data).
> +		 */
> +		if (folio_needs_release(folio)) {
> +			xas_unlock_irq(&xas);
> +			if (!filemap_release_folio(folio, GFP_KERNEL)) {
> +				result =3D SCAN_PAGE_HAS_PRIVATE;
> +				folio_putback_lru(folio);
> +				goto out_unlock;
> +			}
> +			xas_lock_irq(&xas);
> +		}

[Severity: Medium]
Does this double mapping->i_pages.xa_lock acquisitions for every folio
that needs release?

No XArray update happens between try_to_unmap() and
filemap_release_folio(), lockless filemap_get_entry() lookups do not
serialize on xa_lock, and holding the folio lock already prevents removal
from the XArray.  Acquiring xas_lock_irq() right after try_to_unmap() and
then dropping and reacquiring it here doubles IRQ-disabling xa_lock cycles
from 512 to 1024 per 2 MiB collapse on ext4 buffer_head folios and
AS_RELEASE_ALWAYS mappings.

Acquiring xas_lock_irq() once after the folio_needs_release() block would
avoid the extra lock bounce and simplify the pre-release error paths.

> +		/*
> +		 * Private data can be detached asynchronously without the
> +		 * folio lock (e.g., by NFS commit completion), so the
> +		 * private-data reference accounted for above may have gone
> +		 * away before filemap_release_folio() ran. If that masked an
> +		 * extra reference (e.g., a GUP pin), collapsing the folio
> +		 * would orphan the pinned folio. Re-check after private data
> +		 * has been released (or was detached asynchronously) that no
> +		 * private data is still attached and only the expected base
> +		 * references remain.
> +		 */
> +		if (folio_has_attached_private(folio) ||
> +		    folio_ref_count(folio) !=3D 2 + folio_nr_pages(folio)) {
> +			result =3D SCAN_PAGE_COUNT;
> +			xas_unlock_irq(&xas);
> +			folio_putback_lru(folio);
> +			goto out_unlock;
> +		}

[Severity: Medium]
Can a folio become dirty during the filemap_release_folio() window and then
be collapsed into a clean new_folio?

On a writable NFS file with fscache, nfs_fscache_init_inode() sets
AS_RELEASE_ALWAYS so folio_needs_release() remains true even after
folio->private is asynchronously detached.  On a large folio where
folio_has_pincount() is true, a FOLL_PIN holder (such as
netfs_rreq_assess_dio()) adds +1 to folio_ref_count() and marks the folio
dirty via set_page_dirty() without holding the folio lock:

CPU0 (collapse_file)      CPU1 (NFS commit)       CPU2 (GUP writer)
folio_has_attached_private()
  -> true
                          nfs_inode_remove_request()
                            folio->private =3D NULL
                            folio_put()
folio_ref_count()
  (masks GUP +1 ref)
folio_test_dirty() -> false
xas_unlock_irq()
filemap_release_folio()
                                                  set_page_dirty()
                                                    __folio_mark_dirty()
                                                  unpin_user_page()
xas_lock_irq()
folio_ref_count() =3D=3D base
list_add_tail(&pagelist)  <-- dirty folio collapsed into clean new_folio

Because folio_test_dirty() is not re-checked after the post-release
refcount check, the dirty folio is copied into a clean new_folio and freed
while still marked dirty, losing the write and leaking NR_FILE_DIRTY and
WB_RECLAIMABLE accounting.

Re-checking !is_shmem && (folio_test_dirty(folio) ||
folio_test_writeback(folio)) after the post-release refcount check would
close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B0B95997440=
17303A1706652EA3613ED6709@qq.com?part=3D1

