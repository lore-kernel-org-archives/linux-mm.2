Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DEA9606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lb8eUDNN
Received: by kanga.kvack.org (Postfix)
	id 5F2856B05B9; Mon,  7 Dec 2026 22:10:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A2836B05BA; Mon,  7 Dec 2026 22:10:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BA136B05BB; Mon,  7 Dec 2026 22:10:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1D3696B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:10:50 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8369E40BB4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:10:49 +0000 (UTC)
X-FDA: 85519338618.21.9FA974B
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3238CC0002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:10:45 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=lb8eUDNN;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf28.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796699448;
	b=yA+cvid3GmcmuUxtpgV4bOaHlxifgTALtfErmldrOEOuG757ezI6o5ZpxdXPul6IgjwHml
	QceJ5MkPm5P45yZzscdc2Grjw9ohJXUXSMLvJGgshhCPfSh2tFR/H7JQUIxUZ+fLk8KD/S
	cAOATWWzQ8s9eJbMZjM4K+KTAKkMBuI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796699448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s8PefN/o9/cuGrV2Os1+feUHQBtdsqgtKKIwVX4ZS/A=;
	b=kTgcYkBUDKyPVc6GSimD1wU7qHAbitsq0UdjupVPML1YyN+LyaqL9i5SB7MWSPkfn4yDPO
	5+lDuoIlJ35kAfVugy4zLGlLA8VYL4ah/1aymsgWRZXde8dB5trtzqmHF/0IwH3I4/uawL
	cF5+NaZoCa4Ou2zF45XrN/GsF/I/lKA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=lb8eUDNN;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf28.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796699442; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=s8PefN/o9/cuGrV2Os1+feUHQBtdsqgtKKIwVX4ZS/A=;
	b=lb8eUDNNpdyo6ubIc9voszoqcbtGjDDx25/G7H0KqH9wi+kcfY/9//2PWc5MP1s0F/Gc7xbWlJh2FLB1Rm0C6DtQO9e6lYcgqzCW/B1xbv3Y1zPlfGGd+N9ykVwwK8Kn6aMzrbMVW0AhjagJNhDYj/Pfs4glp4JpzGeqEfhZS28=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XGex90B_1796699439;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGex90B_1796699439 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 11:10:40 +0800
Message-ID: <220040d8-642d-40e3-966b-a15875be1bde@linux.alibaba.com>
Date: Tue, 8 Dec 2026 11:10:38 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: skip fault-around during hole punch
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>,
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, stable@vger.kernel.org
References: <20261207230805.3005925-1-kas@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261207230805.3005925-1-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jyn3msdcrt4zqccuoy1dxpncz9sjkoja
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3238CC0002
X-HE-Tag: 1796699445-170762
X-HE-Meta: U2FsdGVkX1/dxL+EqC7APdpKBVdPXCDNwE2cNYhEjhPcrW1h4E68oM5aK1e4IVfcKFYsF2JZDpo3BofQO8lvaENkSkkP5l3bL2ILsnJJL9TzMOFcEmWM+eA2HpdbLpaHL9YpB3figfIbfE5m02iVdjml438o4JRn8dZdaTY8FAdwcKtoTF1qCEF2ehRUFfOlVXkWuNMbmJ6jdn0RKnQNZr3WwbFYFBZM0rm2ffdZIerd3Pb56Ujh62/ACqV/S3TANshBKv8P6Qk7N0EY8MoijEOXTeAN/xuqfAfysuzgPR8Sn1JoJvdMh5vxJoPpK9B5O0NNjceWFurrdlkF5qourpSk0zAxNGyLpOCeKBwA7JpugJJ77+giLn+AlypzOapKmcJDggF4LDIQfwGd4x+JsNXiovz0Ffkns8NB+byK9E7jhUlV1TRyuf8sCwGvbYpeYgmm3QfxDWWDHC0QiHv/X5QRfmdZcb2r+NzhivjMZEu1aXKnAeXH+sXuF8ZMGkqCvaos00xDH7QwzSUXZb8msw/A8fNrg0q2EJDlySggFLOOqaai5B9Si+GsnfmtK0/R32M/d3Tzm4fUptS/TXlUCQ+8n/RqRwOFL7N5wf9WH29oOLg1fLf0DE+UipiokzHaOyeyI9JWNgCySVPROpu2U7EZiQkx+LqroZqhQxP46VEWLHfTJxl+Vsqvq8VGa8038h8KfyHrOsxc/P+FpHkJgavxQtQ+Iq7KZFUUxkOvrsJy4aL1t6BS/8XZYp9H7nO5At6HEB7zq/eTpoadvjgHbFLYr5udPxiylxw6kCA04IkMI/IAR0JycuQ9cmsji5y07sOhr9kHaosnimYudpXNoGh3/WWgHXFoQHQTA+BQqsbLhm6L0yEcfzlTRBoPB7KX1GTTKJobyXOU/rGugYqnEPfrOQ9BEMf7wwjDWLetPqDkClpnC8YEa1SiLiRDzmrIzjyPuvYlqdOuhjxL5W4
 rP/85btL
 M4iixNfossjSF8m3FQjK9+5EULDP5qBUIzaOFjpXoLK7oweYIcuNKQp/KXKIGQ70lC24YpTJ4PPGnOX8B3qR78U2mPvFPFCGB1QWM9YfFW5tn2vd+Q52lQuIWWIlhkbRFLsgwcEA/caJkKH7/vIYJxvmT88zriyn7T4MtoF/9XsLH0l89+jL8HCj8DofbZLQoQRN7Fb8dxeX7UX+mn2ELMLXV0N9eWoYZh9mYztspYHoLCTMxMcXHWPDHS6dI7aixO5ctVYCZHl3juecc2ZJ1AjZF1MvRkRHhiz4uTCS4s6kTKVCE6xPsW0vxjOfs77meQzCEDzArRcrN6kvlC2odDchfo30JRBzkE7HC3f6tWcTAeoJW8FG4ZMtyn+bO9+3XrGWrhYANvVIHSwHIozvJWXRkgIJuDnM6/Z5G5CUOSAiPpTUvk0tK90oELxIYZTZDXuwhaSSyNwuU290Xlz2r6KoVQZdUJQOhnWpU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 7:08 AM, Kiryl Shutsemau (Meta) wrote:
> While punching a shmem/tmpfs hole, page faults in the range wait in
> shmem_fault() for the hole punch to finish. Read faults try fault-around
> first, though: filemap_map_pages() maps the faulting page and the pages
> around it while they are still in the page cache, and shmem_fault() is
> never called.
> 
> A reader that keeps faulting ahead of the hole punch remaps the pages
> before shmem_undo_range() gets to them. The hole punch must then walk the
> file's VMAs to unmap each of these pages, while holding i_rwsem.
> 
> Consequently, any user that can read the file can make a hole punch, and
> writers of the file, stall. Many mappings of the file make each walk
> slow: with 20000 of them and such a reader, punching a 64 MiB hole takes
> 16 seconds instead of 10 milliseconds.
> 
> Give shmem its own ->map_pages() that leaves the fault to shmem_fault()
> when the fault-around range overlaps the hole being punched. shmem_fault()
> then waits if the faulting page is in the hole, and maps only that page
> otherwise.
> 
> Like the check in shmem_fault(), the new one can race with a hole punch
> that is just starting. That is fine: racing faults only need to be rare.
> 
> Fixes: f00cdc6df7d7 ("shmem: fix faulting into a hole while it's punched")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

