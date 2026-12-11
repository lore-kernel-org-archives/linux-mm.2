Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEC7E606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baXWs/PM
Received: by kanga.kvack.org (Postfix)
	id 0066C6B05F5; Fri, 11 Dec 2026 14:40:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1F986B05F7; Fri, 11 Dec 2026 14:40:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E32C96B05F8; Fri, 11 Dec 2026 14:40:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 691FD6B05F5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:40:35 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F0D4C80B4E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:40:34 +0000 (UTC)
X-FDA: 85532719188.19.A74A377
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2A0BD100008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:40:33 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="baXWs/PM";
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797018033;
	b=F5xU27T7aE2RDjvnu8XYkNabmdI1gBNfSeOAh5eCGuFwu3KSmeVJB0SxijOkFSGY6KUTYU
	LeSaGa5/rUFcjwKBqNRZ6pjuTTmDAQ4w4HVApdwo5ZRo2qUSDD9eoOHNaIXJ1gW0lWU9UU
	CXqjPWNqF+Ij9r3EP8pmWHMD6VBtA/4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797018033;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jUKf45pjk4qrn3K1wasPmn4KOPpGywE5gJlnLM3mCns=;
	b=Vxi/LgobllfXI/QiJ0UR+Q72lWazgZzXXDWRIniebTw2jxRkwLBzJFr3Au8pMNbmkBwX6x
	BUt+daEOmHrU66mkVfiJOKNkAh9rwVXfXLG9U7SGXXALEzP+8Sbb1TY8e6RCSmcNFw4Eek
	+9UmnYlLfr+VgdF8Ajq4BsLnIA6lDc0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="baXWs/PM";
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3187E4031F;
	Fri, 11 Dec 2026 19:40:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898621F01563;
	Fri, 11 Dec 2026 19:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018032;
	bh=jUKf45pjk4qrn3K1wasPmn4KOPpGywE5gJlnLM3mCns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=baXWs/PMJl7n3Dvx+wJpkHIuXUPuCzRb4hud4xMphaa7wNfWgbuYSpMtiMpYfKpVm
	 gVgwpnfL6+TwRI0h8wa8g5cfIHon3vwZPBC2S49cv+xfXgPu4AKVISYrsU320p5O0I
	 oqWIlEfk7us5/RS3VJdQxnTYDCHHQjuM/2cPGEHol5Xtpares8Ub3mOXLr8xNVMhW+
	 Ze6ys6HRHjhDIV/vHu7qusjj4mo2XVWP5hBjKqTEwIGTescSfXGSxKl6R4UPK9rvVh
	 lc2xPffQrajLrty40NtSkC3Ia/7C8Uw8KwEXLHnZKlEyBB4JbjELwd0G/7YK/L/z5c
	 hYVEC4FNHqQAA==
Message-ID: <sashiko-outbox-264446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 62/65] selftests/dax: test private kmem devices and
 services
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-62-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-62-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:40:26 +0000
X-Stat-Signature: ryt4jewhoz3fqodhob4aty6dg1hmqq6s
X-Rspam-User:
X-Rspamd-Queue-Id: 2A0BD100008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797018033-33685
X-HE-Meta: U2FsdGVkX1+9W7UojHxo+ia+bZk7TZBW/tq49YnX1PraeIEtYsHDdxhtmsHHTmuXQtNEcj9SK6l2QNK7lhSC3GAtktu/QlAJMTrR9hT7H2gRKct3TLa6qomApcK4oBlNdhvT23J5ObFL6yH07PYm7eDqWfKZRYdiQYPWyou2vFOGLguEUB5RNfTNyrvQCLWfm94NGo6Qi/4zsmZlIVZoKn06HrKvd5Z4OatrScZXebgJuBTFMJ6tHkWNYGOZika3AjxKUus7Q6I8/pZ6PGacGMW4RObXuS1uDs87Nd2ci8uf0JUZrUv9w0c8kjDMobBe0laPDV/0WEcqoiFW5+g4iFaAcVOUDVB068P3hfLUVfFvYZQLkdyugJ2aZP2gJ0S+aYfrIH5GgXoAwqeBVOCv1qk6G8CKg9HQRP1i73j3GApOFyeR3iOGt2I+AqmC0XnI2YlzEI3S3wFgOgAXKE+KIUpQ09WRpwhORFbpWulHGtwgOTLeltnlKZ2Cqhurmf6c8CDfP9AZnx2sSskxIu2zTdAZ6IrKDDIJT3so4IQlIwhPKljVTD16m50at4ja7eZ5gInC94e6/F5woUDkbgukLkv4uF9d4o5K0EYA5SKhs0f4A3h9XJnfI3FONppzzhqak0rL7t3HbzL7CMLAnsjTu5PtwPeRFEA+psZ3QP4oWGVLYGxYamyCuli3pUS8mJV5Ex+dMzq6KrgUsXoOytjcp7YvWcZkIImhoco0ETxa6bgH8s2tfeJVEFKpZ80SJhwdRVhOgFNPEJRfU9KduWuA3dLW6FRivUgorY5M0y67QoVSIakHc8iKdfficCe6bJtFh3xjYmRYbeeeA5xlcto9DDunTLuVCzvti0x3OXKYPU2z+KxOU06pulwv1vRn/V03jjTDWLWy0hAdahFlvUccGqGlTI0C6cghF+eWQjCMxfV4Xpi9LFZ0IrO9+JHGWVycC68H4v6q3/pUNFSh3Ao
 Bl36uzag
 7sIYKCCDsw0VwwQNHNSFQP6fhUMiI4p419LpdgkFBxmeQW3a18QiZucUkoPCINHliJGzWBdNLC19OVZKVPaP96n5MLcO5/ZIhIKDNzrdxMCnhzuLzUnaTXc0SZnbRCDhUvk3867FnAkJKzBkIBEkirKg6xxV6N40yT8clFXmtftKeJgc2vllWF//8G+Fs+8UaLeYUXS8+6xKKfqP8YS2Hqkhm22+l9QmHUC5WqImxd3tH7mPkzo8y9Pw+qiw/0Q6hnFF66wXRcaNYdEoDzhww6CDM3VEO8sFOSPENChfOHsAJ6cb+538fO6lKcUsQgWUTTk5ioJDIOVI6R3HAkFyiEOCsJ9NCQmX2RooQW/UBPJD9CpevJZxvKFKyWI2sCL+Gzk77B1MAQD0kTuwW+qQYcGiIDrNsNTrPVvQZqaF1qDYiZgkw06tnKSroW+tX0wVe0ttVtHNNG781KrvNLmuqv3lGvqutiWHrozTQcn2IyVhHB8l8PpUzJTIENQaGKrmHGoWwVt0yqdP8oY9TtfpNT+d0VeQLOtNNATJDRHltKwAznHwtXJD3ycazBg04/pKfMK1kQVUYlaMdpsUQGn58nurnWgz6QVpyOHX50bD9kuZigPyPdw4N3OCQLA3T2Hp+BIQclwY/mr62bZz7iLdtdgfkgDPUbTQ2eg6szArdKjC400DcUFlNfx8DcM9A3cEUOqDLXgLPn1UwAoF/pz2I1ci6v18Sy/NazU0BOUZ0Sdh3KMwwM6PaCXRSdmzY/9ECDASswtbvBXNd0LgKFWElLa4Oa6/6z2CABYxFlDhiW5IWNWg/43imr0G5+WDR3i5uYejjtDEG9opLznHuAjmcRgeTWkaj7vnHVOa/LO1LRLCFN4PTI2f7pYsB3pSOJM1uSTF9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/dax: pn_cleanup() uses return in EXIT trap, hiding
  restore failures
- [Low] selftests/dax: pn_unbind_kmem_private() unplugs unchanged kmem
  devices
- [Low] selftests/dax: pn_kmem_bind() deletes pre-existing dax_id on
  probe failure
- [Low] selftests/dax: config omits CONFIG_HUGETLBFS=3Dy needed for
  HugeTLB tests
--

commit 610f4c1d3df198137962a5a5f4511df2ad3e19a7
Author: Gregory Price (Meta) <gourry@gourry.net>

selftests/dax: test private kmem devices and services

This commit adds kselftest scripts and shared helpers to test dax/kmem
private mode across memory hotplug and verify per-node MM services
(HugeTLB, kswapd, kcompactd, compaction, and reclaim) on a private node.

> diff --git a/tools/testing/selftests/dax/config b/tools/testing/selftests=
/dax/config
> index 4c9aaeb6ceb41..42853ed9e99f5 100644
> --- a/tools/testing/selftests/dax/config
> +++ b/tools/testing/selftests/dax/config
> @@ -2,3 +2,5 @@ CONFIG_DEV_DAX=3Dm
>  CONFIG_DEV_DAX_KMEM=3Dm
>  CONFIG_MEMORY_HOTPLUG=3Dy
>  CONFIG_MEMORY_HOTREMOVE=3Dy
> +CONFIG_NUMA=3Dy
> +CONFIG_COMPACTION=3Dy

[Severity: Low]
Should this also enable CONFIG_HUGETLBFS=3Dy?

Two of the five tests in kmem_private_services.sh exercise per-node and
global HugeTLB pool sysfs files, which require CONFIG_HUGETLBFS=3Dy.
Without it in tools/testing/selftests/dax/config, minimal kernels built
with make kselftest-merge leave HugeTLB disabled and skip both tests.

[ ... ]

> diff --git a/tools/testing/selftests/dax/private_node_common.sh b/tools/t=
esting/selftests/dax/private_node_common.sh
> new file mode 100644
> index 0000000000000..b30ad9684872c
> --- /dev/null
> +++ b/tools/testing/selftests/dax/private_node_common.sh

[ ... ]

> +# Bind device $1 to kmem, adding an ID only if kmem does not match it ye=
t.
> +# The probe adds the device's memory offline, as pn_setup() turned
> +# auto-onlining off: memory onlined as common may not unplug again to se=
lect
> +# private mode.
> +pn_kmem_bind()
> +{
> +	local name=3D$1
> +
> +	echo "$name" > /sys/bus/dax/drivers/kmem/bind 2>/dev/null && return 0
> +	echo "$name" > /sys/bus/dax/drivers/kmem/new_id || return 1
> +	PN_NEW_ID=3D1
> +}

[Severity: Low]
Can pn_kmem_bind() delete a pre-existing kmem dynamic ID when probe fails?

If a named device already has a dynamic dax_id on kmem and
dev_dax_kmem_probe() fails, writing to bind fails with the probe error
rather than -ENODEV.

The fallback write to new_id then finds the existing dax_id in
drivers/dax/bus.c:do_id_store() and still succeeds because
__driver_attach() drops probe errors and returns 0, so pn_kmem_bind()
sets PN_NEW_ID=3D1 and returns 0 without binding.

When pn_online_private() later fails on $dev/state,
pn_unbind_kmem_private() writes the device name to remove_id and deletes
the pre-existing dynamic ID.

[ ... ]

> +# Restore the device recorded by pn_bind_kmem_private(), if any. Every s=
tep
> +# must succeed before the record is dropped; otherwise keep it, so that a
> +# later call can retry, and fail.
> +pn_unbind_kmem_private()
> +{
> +	local dev=3D${PN_DEV:-} name driver
> +
> +	[ -n "$dev" ] || return 0
> +	name=3D$(basename "$dev")
> +	driver=3D$(basename "$(readlink "$dev/driver" 2>/dev/null)" 2>/dev/null)
> +	if [ "$driver" =3D kmem ]; then
> +		echo unplugged > "$dev/state" 2>/dev/null || return 1
> +		if [ -n "$PN_ORIG_PRIVATE" ] &&
> +		   [ "$(cat "$dev/private" 2>/dev/null)" !=3D "$PN_ORIG_PRIVATE" ]; th=
en
> +			echo "$PN_ORIG_PRIVATE" > "$dev/private" 2>/dev/null ||
> +				return 1
> +		fi
> +	fi

[Severity: Low]
Should pn_unbind_kmem_private() skip unplugging when the kmem device is
already in its original state?

When DAX_KMEM_TEST_DEV selects a kmem device whose memory cannot be
offlined, pn_online_private() fails on its first write of unplugged to
$dev/state without changing the device.

pn_bind_kmem_private() then calls pn_unbind_kmem_private(), which tries
the same unplug again, fails, and leaves PN_DEV set.  pn_setup() then
bails out with a spurious "cannot restore" error (or aborts auto
discovery instead of trying later devices).

Checking early whether driver, state, and private already match
PN_ORIG_DRIVER, PN_ORIG_STATE, and PN_ORIG_PRIVATE and clearing PN_DEV
would avoid unplugging unchanged devices.

[ ... ]

> +# Restore the device and memory auto-onlining, for the EXIT trap.
> +pn_cleanup()
> +{
> +	local rc=3D0
> +
> +	if ! pn_unbind_kmem_private; then
> +		ktap_print_msg "cannot restore ${PN_DEV:-the device}"
> +		rc=3D1
> +	fi
> +	pn_auto_online_restore || rc=3D1
> +	return "$rc"
> +}

[Severity: Medium]
Does returning rc from pn_cleanup() hide restore failures in the EXIT
trap?

Both kmem_private.sh and kmem_private_services.sh register cleanup on
EXIT and terminate via ktap_finished() or pn_skip(), which call exit
explicitly.

In bash, returning non-zero from a function inside an EXIT trap does not
override the status already passed to exit, so a failed restore still
exits with KSFT_PASS or KSFT_SKIP while leaving the device or
auto_online_blocks unrestored.

Calling exit "$KSFT_FAIL" when rc is non-zero would report the restore
failure without masking an earlier non-zero exit status when cleanup
succeeds.

Also, pn_auto_online_restore() failure emits no ktap_print_msg
diagnostic, and cleanup() in kmem_private_services.sh does not check the
sysfs writes restoring pool_before and global_before.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D62

