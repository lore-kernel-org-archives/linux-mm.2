Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E6C9606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYhT8qtg
Received: by kanga.kvack.org (Postfix)
	id 9F6306B05BB; Sat,  5 Dec 2026 12:33:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CDE06B05BC; Sat,  5 Dec 2026 12:33:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86E6E6B05BD; Sat,  5 Dec 2026 12:33:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 549C46B05BB
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:33:12 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CAFD5C06BB
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:33:11 +0000 (UTC)
X-FDA: 85510625382.09.D39F2A3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 26FEE40015
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:33:10 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FYhT8qtg;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491990;
	b=GeckLJfOOrPsCrbNPdrvtXskYpMVJB3E6uClYgFq1WoSLs4SvPAVfDdUmE5zOFWYSqTTD2
	h2sL0fuB+xzvAVCIY1OeiiJiNRsHDj7KSi0TfZXL8qlLPGR8S1l0AwYrGYMeN7Y5rVBEtj
	ic/v08F2AE7DJsn10f5/nH7XRBsM0cc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491990;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hph1Z+HoRE1ixZNjJ6Q5iBTH1KVNKs2QA4TwoqNsjmY=;
	b=CrGqh2B3lcEnzhTYEhACRO8aVcm14ZfykLPHO1RYnubqfWjI/K3g/O6b0P78JEwyzyRBjV
	NfTaThlcIvwwA6rRdeAoGHFA9ZjI4OhYqf102jOG1kbMyQJS66Z1mXnJRYIAJ+gebVetuL
	k7VWqrwj7WXEZL2HESUaeaoGxUqNCus=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FYhT8qtg;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2A8AC407EB;
	Sat,  5 Dec 2026 17:33:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714E71F0092B;
	Sat,  5 Dec 2026 17:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491989;
	bh=hph1Z+HoRE1ixZNjJ6Q5iBTH1KVNKs2QA4TwoqNsjmY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FYhT8qtgAF9KkW7JMFhTefrQvnPFbBtFvsd6x49ELgaouu2+vbd9mk9VVtfFnBRjl
	 NgI6oYx2bbdOptYMANDWaJ2UBcDwew9dv6IJ/ivl/NPDb6cCSMe78sl65ibMUJz7+j
	 PgjG7qJbk1OhyQuCnmG2Zea3ZhVmaRQlIeXA3KMrITpTJhnCKEQb2imzxD7SBtLc/3
	 qL8RP2ceCR3MXjdRVfiC4b8xn7GJJzzv1J2xM/z4Sk4GUVuJXTYJqDjYc/u2NsY4tM
	 c/YzJNbdayVBsO+lzTqO1V90Dfc7odvVTt50JIGBjelcwqrEZVXsnMnOHEz1BQ1iRG
	 l4iyHJqACPUJQ==
Message-ID: <sashiko-outbox-251770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] selftests/mm: don't use killall --wait in
 charge_reserved_hugetlb.sh
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kurt Lin" <lylin1023@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Mina Almasry" <almasrymina@google.com>, "Sayali
 Patil" <sayalip@linux.ibm.com>, "Zi Yan" <ziy@nvidia.com>, "Song Hu" <husong@kylinos.cn>, linux-mm@kvack.org, "Li
 Wang" <li.wang@linux.dev>
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
 <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 17:33:07 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 26FEE40015
X-Rspam-User:
X-Stat-Signature: spy1gxxfhtbp8azjhh4grbz3mz41erf7
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796491990-890043
X-HE-Meta: U2FsdGVkX18WGQg9N1+528KG7jVPWZrobcRhqxFhDESbxz0LEjrRVh3btw16AtqCrT84uh9lLgG30VP6Zz2bDxgvYpR/A2m/XJOW4JuT0BuyuIPP4aQ3RMMSkMOXpgoJpCwNb9xz+EZM2A7QRFvWSvLzwBzI1me2TgPrrYBKbLH+sUNFk72x9QsoPh9A11UyK/tkpdYCYSeMWDxUaEyPUHAkM71wFforU9e0Qlr+Wp/s5Vk1Lx53rvRBxYeIU1gb/Jg4T/cZ71GHO/2xND4Dpu2xHI/cOYvVoWtPdXPKRbfqnz65d85MLZ5tWMIHcfXOsknVV43dMqwKPABMQ4hW3dXfbSSsVDXRR+sxGAodGTg8A5B3o2O+UYAGeUc4w/bm4SCPfktY9EI5YAzK6SS2aKgfzqbInhQBEGZ0M72P5gbZ1wfluONfXOlCkmfNZh/MkDYm3sgWyRj6uJ2oKYnur9NSqufMPU0TmsOdf/MORXmYAYFZkRlWuLbQZzqAlurjfmpgEe0pJfD2ys78bQKrtAIA5ZeSkEv1ZwPQ0h9PZA3O7eKk4YgQ5A8J87jYuO1VKQiekWiRHy8vvFHukTbS5sifteE+wlAPDM5zA1H60SjjvYAh5wJBUwVsXfxeDlN25R/llRiTgBNKaPn4GFcWwE6HCCdhPMuVYP2m9jwW/kLGh1r24e/fOOZQn9nq01Lvb7G4c+YtL2UxJTTAAZcgx4g3eGP85xYQER7L9jH5a1U6lj32mR5c9xshpxWDniulzQ+kffkfSI457pFTdoeV08+LttuJOxNLEWxlbbZXC5lxG8BOyhNHPhKi6Fjk8cNTfEwCadDl89f8K/yWDGV7BysPBUZMS1lcUbPFsjjVOd5eRFsNUqLn2vqmDN8U4/xfJnzuklmuqc7esb1hGbYa7Wb1FPgawPoWuyTXzl1dsLun6aF7eDWJX4xMD4OC4s0X1LdA/L9iPAOkqezT9kb
 JhIecudX
 GyzzT35KKq+B6db+ApLEHyvd//+hgMIsoTivgA9zFLNu0ZENSCmR4DKzLcWMfa7mcZYHD9FtoV1ah1wHHnl80mii02/cgr34Je+/nuq8wSHeaBHQBpS8omfyo7ukiuDHy3LHZBRH5auxUwx2QSBeYZkJ5BFp6BPajWaHKt6cxynXkWHm+Mfwjur7vO3yzqlfudklptXATfvz+AY3dkUrLDV0XPv9TVFU05CpD/N2whvsytva97aldfwC+Az+2XhAb1rXfPbtWgy9QZ+zJtsMt7+UxhODJIbQg/KP1jktGaHjvzvBNhFoEAdUkLXN0UCHH+qUYye7yJsv9SgoAmb+r9dW8/M4bVQ/8mpe7U0qVf8KbdKJLrVu4jkNkDVt95cE1JI1w5ln89e4xo4wHYhRcZeQ+4uVzT3NM0kNSl4lpp+9rvcwLruUhPVdPZrLEyNrtq/+0oK1BIvIXqs097Y1uzlnj+MXZNczHd8xj9pGMsMT1+zqqV4aQRCWEA8zWaNdDmr8uzznDds1NkFf5vxMnTNis8KajSu5yHCNvZm+BNIBerSCOIEUiJ+aehUuIp8Vd7/MCe2UPCPf2I3mWzZQAcyQcAqL6f8tKnaqCUr+Xs+UAIfQb4IstIEb7Oujzjw/v527lp3AhX2Erkz/NMSZtPZ1QTpSKZoF/oLL+6NJG2/DY5plnCOapRSr+FT3x8zUF2BwoBrIkTBZcoIVJ1gJRXo8hvSoxcmBAySPSZcxo2VMD1IDkiUYXaAbvUhUv4ShkbnxYbDRpwYxlLAnsMKfWWSisUQ9T1HoMK5vvqk/bsZlymvJ7RpCrqXc+7KhVr4HhOsCiMZUilBfzmNxW+422V4XYaROxdgxwwDBwYM06YD5vNJI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/mm: pgrep -f in cleanup_hugetlb_memory() races with
  exit teardown
- [Medium] selftests/mm: unbounded pgrep -f loop in
  cleanup_hugetlb_memory() can hang
--

commit 99f77c8eb3b70025b3a8360b125d3f858177191f
Author: Kurt Lin <lylin1023@gmail.com>

selftests/mm: don't use killall --wait in charge_reserved_hugetlb.sh

This commit replaces killall -2 --wait with killall -2 followed by a
0.1-second pgrep -f polling loop in cleanup_hugetlb_memory() to reduce the
runtime of charge_reserved_hugetlb.sh.

> diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tool=
s/testing/selftests/mm/charge_reserved_hugetlb.sh
> index 043cc1b1eb5ff..92d6a66e6a846 100755
> --- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
> +++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
> @@ -286,7 +286,10 @@ function cleanup_hugetlb_memory() {
>    local cgroup=3D"$1"
>    if [[ "$(pgrep -f write_to_hugetlbfs)" !=3D "" ]]; then
>      echo killing write_to_hugetlbfs
> -    killall -2 --wait write_to_hugetlbfs
> +    killall -2 write_to_hugetlbfs
> +    while pgrep -f write_to_hugetlbfs > /dev/null; do
> +      sleep 0.1
> +    done
>      wait_for_hugetlb_memory_to_get_depleted $cgroup
>    fi
>    set -e

[Severity: Medium]
Can polling with pgrep -f return before write_to_hugetlbfs finishes
tearing down, reintroducing the umount EBUSY race fixed by c41a701d18ef
("selftests/mm: fix charge_reserved_hugetlb.sh test")?

pgrep -f reads /proc/<pid>/cmdline, which returns 0 bytes in
get_task_cmdline() as soon as exit_mm() clears current->mm.  Because
write_to_hugetlbfs is longer than the 15-character TASK_COMM_LEN limit,
even falling back to /proc/<pid>/comm (write_to_hugetl) will not match:

CPU0 (write_to_hugetlbfs)           CPU1 (charge_reserved_hugetlb.sh)
do_exit()
  exit_mm()
    current->mm =3D NULL;
                                    pgrep -f write_to_hugetlbfs
                                      get_task_cmdline() -> 0 bytes
                                    wait_for_hugetlb_memory_to_get_depleted
                                    umount /mnt/huge  <-- EBUSY
  exit_files()
  exit_task_work()
  cgroup_task_exit()

exit_files(), deferred fput()/mntput() in exit_task_work(), and
cgroup_task_exit() all run after exit_mm().  When rsvd.current is
already 0 (e.g. MAP_NORESERVE without populate), umount /mnt/huge or
rmdir of the test cgroup can fail with EBUSY under set -e.

Capturing the target pids before signaling and polling with kill -0
would preserve killall --wait semantics without the 1-second delay.

[Severity: Medium]
Could this unbounded pgrep -f loop hang cleanup_hugetlb_memory() if an
unrelated process matches the command-line pattern?

killall -2 matches only by process name, whereas pgrep -f matches any
command line containing write_to_hugetlbfs (such as an editor open on
write_to_hugetlbfs.c).  Previously, killall --wait only waited on pids
it signaled, so unrelated matches returned immediately.

Without a retry limit like wait_for_file_value() uses, either an
unrelated match or a write_to_hugetlbfs process that does not exit on
SIGINT will spin forever.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-hugetlb-ch=
arge-multi-cgroup-v1-0-e88105afc12a@gmail.com?part=3D2

