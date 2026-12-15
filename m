Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 488F2606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZowcpgBa
Received: by kanga.kvack.org (Postfix)
	id 5CF846B05BB; Mon, 14 Dec 2026 21:58:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 559DA6B05BD; Mon, 14 Dec 2026 21:58:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 46FE06B05BE; Mon, 14 Dec 2026 21:58:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 13BAA6B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:58:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 60884C0634
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:50 +0000 (UTC)
X-FDA: 85544710020.06.986E8AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id ACCC4A0010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:48 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZowcpgBa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303528;
	b=1v0B5G6xi2saiBs/qTk2mA1uCuHdpiXaGOdvBglywJqemSoQOkEPPejGBcs88wZbEDH0NP
	TWq8V/cPmFBMtqnUwhLOeWORySkpdDbFFb93lKrbsJZyZ73C8kvPjySAbEJFtEjCjqA28e
	Wjc9aFOefn8+6jbSq2WWaPglUw281+U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303528;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oALiwFsFOzdYjnhu8NCl6a31gskGJsGoYpBd51uu6pM=;
	b=16kBYaIMX4O5g2aWXBzIhCpPFWNMkBewdXPs0Z3JBiqSOIKMz/OA38s7YpMKuBXffN1Ms2
	pLulMN9EG/dULmz6vyNGd3tw/+JzTfXoaL7pidRiBY6XuHewf4V43NGdaImt/bfgNF/SH5
	bU3ZETOno4GsLwkhqF6VEZEk6XYLwig=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZowcpgBa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 45642613F7;
	Tue, 15 Dec 2026 02:58:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1DCC1F00936;
	Tue, 15 Dec 2026 02:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303528;
	bh=oALiwFsFOzdYjnhu8NCl6a31gskGJsGoYpBd51uu6pM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZowcpgBaHx0AX60ncpGfdDLNORjs/zSHoK+wezLxRtCCFUBVMfCGomYj2ul9iY9sL
	 G8qelwnl2uGZmhqUR9W9ZHUmYhJ9pQWbZuOSLv1m7pbGnWH9HId8uzZza2WmVkQGgm
	 bg9Y473GQRqsSSbFQ8sqreLf4uS6LIjyOBIR5LlqcAtHzYWlwSGHbs1+rF1SF5cqZn
	 kFN2DaEjycV03uG+xH0iOt/K0vR91cC/Av/TmxYTBi+gKkR58FgY5nQEeKUuL2iFjN
	 6Q9Qt03tLex3f/yENx46sD7d3BNxMc+YpM3IMx5TkpEB5+sLqtLrr7840xhWnxk+QD
	 1b5b44gSzehrw==
Message-ID: <sashiko-outbox-269857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 07/21] selftests/mm: add reserved allocation above
 floor HugeTLB test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ackerley Tng" <ackerleytng@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, "Aveline Noir" <jm5905938@gmail.com>, "Chris Mason" <mason@kernel.org>, "David
 Carlier" <devnexen@gmail.com>, "Gregory Price" <gourry@gourry.net>, "Hanxiang
 Xu" <xuhx@hust.edu.cn>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jianyue Wu" <wujianyue000@gmail.com>, "Jinmeng
 Zhou" <zhoujinmeng@bytedance.com>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, "Josef
 Bacik" <josef@toxicpanda.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kaitao
 Cheng" <kaitao.cheng@linux.dev>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Lisa Wang" <wyihan@google.com>, "Usama Arif" <usama.arif@linux.dev>, "Wupeng
 Ma" <mawupeng1@huawei.com>, "Zhao Li" <enderaoelyther@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-7-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-7-643564f4f9c6@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:58:46 +0000
X-Rspamd-Queue-Id: ACCC4A0010
X-Stat-Signature: hfk6h9actbjrusmwi1ng9mq3z8otwefw
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797303528-631949
X-HE-Meta: U2FsdGVkX19ptfvz2bpEE8aLhazqjooptkOisSLjChtgdKhFkOBd020wfeviNKrvbOk/zfxww8RZ0bFe+o+skaEwX7YJUqN5jtvAkH1+sevddzEyw1TrX9STersaSWuOZIpfiElUx7jAkAQ6eq09HGqQV/2k1MBBXtNL3ZVhR7lqX9lj6o+O1FgSrxa4You/N0vnuJTRw069Ksb4yTvAOdDnFUG5lpLQzY2NltYRqzuLZYC5RnLNPIgaBEt/ds3Wk74+0Mfso+fGo60KkmwUZU9z/tWj8JLSPIDsrt/1FYcMl0mP58EYNxF7LXG5S+l3v4QegiiflF0bs3kUXkq+VOswLrjGArH2FxWoduSnVUbDaKKqHOyoePnWPGRru+OliDVon/CI0A9hHGL08kfelOnKG2Sy6PgP0DBp7+QPl0NPeaoP0GoVJgtBQeAbl6RWaMZAiBRVLnHTK5N75/W8lHSUqsx5VCaGowm/33buQFjGaHHdI6xnMqCUwyaw0wqKxUULVHckIWoarXl//ADvxESWAzQvZ4MNiAgLj5UzUWgBIEsKwX9gRgsdn0wJJaJyz3yFJyLC6dyXwDe5uWn+b6p4hnr3vZF4ATypCiJs+/pF5zBQl5TLtf0nGvsQms30XVbqqzeNhbixt3LrqVAp8Su8gbYGmnC7h8eedUC0GnjVn8Q5FytoXPRDcWM5Y50CaJutThJZe/4A0zTX6xac4y85YP0yGgcz4gxr1Kdxdr95ZiHXOLGPgMu5ursXOaDuvz+5/yhQEmPrtOqfhFaH4kyMMGtZNeCi7be9RLY25ynduoL2+xVsneZsWFBvgYyAl0LeI+DGzn4DqAOTb5afJgX/Sl8L65Db1pP+mGYxdifyx4yz5kWbAg+g/pD3EtWWF34IjKyuPUEpgq5Cm0QOHD0EwhUrkoPWkZaG43WSD1UeEv2J70262SnsjqcHNAbYYxuq+gzAA56TzlpfcSd
 UbAzl7Bz
 d5Y05WYeJiSsopUyJiPVFuu2UdERvqbueLfLReVG0x8tHwWzDPo/BiPoUx/ToXCuDI9dQb4ag0QN4CSzRyZbyULsLSyeRwkkmErEY6X9NlAFceLVuFQGyt8lM5HIOR9gmOSsh9E31qjjiqmqV7S4jje+Er8PRA4KDXu8dLqHhwwscQC4ZhvL+ileeDRY4DSU5X7ETEWSP4XNHFxmFTOjGMUYpbughx5sUNoMwc+xtHacWWsE4jgzSC+ou7y382vDrUZCad2nBHutIra6NR1PxtScpPFjjG9tcoNkSSJkHVE2K5cAPUBkD6VevRk1fbx1Vlzy2WUKVBPYQLCnDssFzxjyjJd0VXeV0/iIx2MU531x+tkqfWp+IVRqQCamME4wTNbNZ1hhzgUPEz/+nutQzTfZdntai34SNApzTcQ45sITmYM8akzRROPdalRKEnsHauw9mekV9kmnKh18Pk3Vg6OV3ytxKYvYFCAXog4qPn0Y+7h+70yhM30jtIbAfLPabbrTaTEcS6QlPDhv/o6Dvz9fkolZHTreM/PTnj7oOAtVB+gqHdQjfD3hMuLYk3Cw7v03TFvsxr5wuKdNA+zrEzxzi9XNg3KegWySIDnPA8yPMm/If/6YJGqFjryKnPrcRTsmplhlXMgNFwSJ/+OibtmU+unc6Gsb3niB4S9UMOp72P3WeXp/svaiYDBHNd61geUZmmx7R5UKRjTorqRfHtTBbNcjwmiaZAdoXmRMFGJlylWBnagYYBsv/bJoN7We4B8iP1qykJbRmpN5TvNdCIYvOzdudQUW0O0YE8Nq6d6As7RDcHc10eYoL4f8VDtbnPUO4ma7IkYrfor/uCzfUZ4WYBw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/mm: host HugeTLB sysfs left modified on
  FIXTURE_SETUP() skip/fail
--

commit 99503eb6ea23a915ada7a496c002d32623450cb0
Author: Ackerley Tng <ackerleytng@google.com>

selftests/mm: add reserved allocation above floor HugeTLB test

This commit adds the allocate_above_floor_and_free test case to the HugeTLB
accounting selftest, verifying that reserving and allocating pages above a
subpool's min_size floor draws from the global pool and that freeing them
restores the floor.

> diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools=
/testing/selftests/mm/hugetlb_accounting_test.c
> index 577af110835ff..6747a994d16f7 100644
> --- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
> +++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
> @@ -375,4 +375,49 @@ TEST_F(accounting, allocate_and_free_reserved)
>  	ASSERT_KERNEL_MATCHES_MODEL();
>  }
> =20
> +/*
> + * Allocating reserved pages above the subpool min_size floor draws addi=
tional
> + * pages from the global pool, and freeing all allocated pages restores =
the
> + * full floor.
> + */
> +TEST_F(accounting, allocate_above_floor_and_free)

[Severity: Medium]
Does the accounting fixture leave host HugeTLB sysfs knobs (nr_hugepages and
nr_overcommit_hugepages) modified when FIXTURE_SETUP(accounting) skips or
fails?

FIXTURE_SETUP(accounting), added in commit "selftests/mm: add basic HugeTLB
reservation accounting test", sets self->settings_saved and calls
kernel_init_system_state(). That helper zeroes nr_overcommit_hugepages and
sets nr_hugepages to TEST_NR_HUGEPAGES before checking for a clean pool.

When FIXTURE_SETUP(accounting) then calls SKIP() on -EBUSY or fails an
assertion, FIXTURE_TEARDOWN(accounting) never runs because kselftest_harnes=
s.h
keeps no_teardown set until setup succeeds:

tools/testing/selftests/kselftest_harness.h:__TEST_F_IMPL() {
    ...
		*_metadata->no_teardown =3D true; \
    ...
		if (child =3D=3D 0) { \
			fixture_name##_setup(_metadata, self, variant->data); \
			/* Let setup failure terminate early. */ \
			if (_metadata->exit_code) \
				_exit(0); \
			*_metadata->no_teardown =3D false; \
    ...
}

On a host with pre-existing in-use or surplus hugepages, even a clean skip
leaves overcommit zeroed and nr_hugepages changed, which can disrupt later
selftests or host workloads. Restoring the saved sysfs values before skippi=
ng
or failing in FIXTURE_SETUP(accounting) would avoid leaking host state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-hugetlb-ac=
counting-v1-0-643564f4f9c6@google.com?part=3D7

