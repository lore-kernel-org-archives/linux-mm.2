Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20E72606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+iONz4p
Received: by kanga.kvack.org (Postfix)
	id ED1116B05BA; Mon,  7 Dec 2026 21:39:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E825B6B05BB; Mon,  7 Dec 2026 21:39:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D97AB6B05BC; Mon,  7 Dec 2026 21:39:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA8EE6B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:39:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 46F3040B17
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:39:37 +0000 (UTC)
X-FDA: 85519259994.09.7589950
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8C1F4180003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:39:35 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N+iONz4p;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796697575;
	b=uHanLoQ5dCsVXaqhNNqXltMAZYxkXW6IIbWMvCQ9DQyxCNDcuPcwyD/StMAjtgXPPdmNyi
	tJJ0msk/UCOphSAOEcrCqk80Z7nKGau0Zsz72DcIRn6oPRXlLg/lQ8gjK2TULSnewmfV6N
	6QE6LNunCZshLX6zWWY++rhLtPQg1sE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796697575;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xKbOpKD0CUooieHK7q29rRkYkGYeEa70iwfTZt0Gn7o=;
	b=usggECFJsQRPxGHYwESisK00+XUYSQ9Ziaf9+d+UEfQqLaYpVsRjLat8ygLNFeUyzyI7cd
	QNevFi0q4QS7OgKFpdli04m8mHkDRJCajSt4zMnnlDCcuI8wnNv0RlavlVqx19QgmRRKyy
	/KVTz8+mKIajHWDWWGpnw5U4g1qYVxM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N+iONz4p;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F571405D1;
	Tue,  8 Dec 2026 02:39:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4305A1F0092B;
	Tue,  8 Dec 2026 02:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697574;
	bh=xKbOpKD0CUooieHK7q29rRkYkGYeEa70iwfTZt0Gn7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N+iONz4pTSl9Ekkt3AKo5HGEJGlfjwK2vs82znNQACkrUIV1P5VEVbEvKrxcgBZbK
	 1XzH2WWAksmUIgxQ4i7UE+UDuqXtvnLbMGIRmEtX6sxkdTzeNTX5cRYLgLSZOqaw/x
	 08RxNJ7GXbouhR9VBk9DmiisbkGczT7jNWKr51Y0RDGh1BHIYQbyLJ6TmbX9GnlXxb
	 Dvl/zgHi4m/Uo4d1lBFlBmCdU4On9Z/zyHixf87GqA+jnCJlLQjXjzcuma9RKBnzJB
	 nZj+KEJAWm3ffhwTNQE7lLrQnl2yk6OYgYfc139qQWde+bhQKx37A42HsbPZ+/39q/
	 a4UNaYv3aWBGQ==
Message-ID: <sashiko-outbox-255649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle
 early access_memory exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208022729.135613-3-lienze@kylinos.cn>
References: <20261208022729.135613-1-lienze@kylinos.cn>
 <20261208022729.135613-3-lienze@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:39:33 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8C1F4180003
X-Rspam-User:
X-Stat-Signature: 6dqqpxczspxywdeajijhi7jid4njy9gd
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796697575-627228
X-HE-Meta: U2FsdGVkX19Lx4ux6Hz8h+TOjSHyVJe1gWEH6P/wlaEf9GMSAvlb6v07jG3jfzX2KpOZZzX+zV4sa/1Twsfg8vnTpfkVKU5St+Kmz4nHSg5yoUIdd8akTu4B5Sr0gE0KV3tKKXHEyr3AFX8XM4iO9+SzBUKXGE+6W+6IELhohW4gmu30IDekrzdB5o2/VzSX1AozymxGUkYicM/DEggSbBiPRPRU8nIXDst1+Oj8UUGYswmdzgizLWEntqDxhJIJlu1Hir5N3v6ChxNUYYZRG+a4lXzpqiDxcBfAakgrtsxvnWBWUumnKlliAccf6iAisM9//Fdqr0HeuIoFwLYDaxKxMusUkQqigx6KW40mxeiHmeZmsB74N/xOXBlOVxGBhFeWZDx+YJ3ErB6yiGTtTHach+X9ddI0M68x9kEdUlH456Y74FWEBYZvz9weDZ4NbrnN7npshTbOv08U4oNaBIY2q8+/pDAfI5B3CrNlMald5YdEbhiKHnCuO8Z9Hxz5mw5caCKqIXEz7Ab4DN9QqZA+9IFtKlttAGLWZ2l+qnoG25BtsuTVKQIDXPoCGmcr1ybFialuBXOpvJn3cw2zufEVTTs0vlPloWmZdO2gTUCdz4gO/1WHzAL40ZwBb4uuRysoHCgd7e6LyjRTneGTkUp+BqJdT5GNUFkKAWIVN14l+Z5RwXzAcZodtUXtB35zRSrr2m35BMROMM+91mu5nkBTvRfuG8Vd363AVmiYoPam1yIjEFb8rKPJ/WMSCXOl1iUngNzkI99gsY8/hUVDUeZdC0HXn0ALOMB3J83ekiuk5N7G6tZAVOjqFPeXkL98HzS+ZkOhVHu5IK36LbOzXrrhxCRSYa1IOGbwRApebYfax7JHo/U1J9YimZMj2VGRZe1wL27uVHYzPlrjlazrSNzqfnl4ZVTVRI7nUgazZG2ivQzckvv58OL60BoinHTR9j6MKL4iW9Ndx/iNCH2
 eVgY8cdQ
 c26iri88oqvwTJpOQZfSoO7pfNU44u6h9aNtJqKujRMQkOrsvP1/YQp0dsqeYLeYTuCAO2j5RAlWsBBz6o8ALS18UHU841p07vK3ebkhvJ4uNL71znyKynEFz+AunMtBFP4qs4nyGPVFyZ8Pif9bRx8dSvWedOe4Kf4aZqJ+3Oh8kKkBGPmayNOQpeA1bTkP/gOMK6lSVVBvsTRA2FGTWGmRVCbz1meI5Wz55XkU0QkIp/2I+od/IgpFROQV5S51MQkxwrCx+92zwqowGRwXw4od5/6uY8fbJS1H08tY3IoEc9ULUbPKxg8ML97aZSIUFhcB0Z4LMzQYYmrVNoiVlF/V47JX9Xv7AqRYf0tTpdQwge0QbDKPD+1ge9eNOmaQScMwPh/MXuQCinFBlHucLSSEJxhsXlOyBHbFGI/DYg2BR7UL2dQy84+usKFXj99rO7M8mPf8w7VBefAT2s6AYAQHuzml8SG6SOYyXh6YyTLQb0A8plBi7O+NYlaz+GrMLW6VZBb/vBGL/6XnS2Ro97Vy38RiyeWbXpoXukhJE0gbgRk4hsJRHclyIZT/YucXo7q9HWTHLpgIOaGwLUfx3Ki7pefi01wbrniGTwcZSGVQJQVHjfs1w2AtqxNl41fZwM2g431H6sYzq5oT/b5Tcj6oqGRm7rFUIUh7su02eGdvudM35JgZwTYXopYDgEWG9sv6/DJuAQXoBO2LAun7A55/gV5kyfEIwApmK4sAxGo5JYoCvfndOqCfNTbJpXj7LJdevIfXPSad4OndwxUKu1a81JVxN25aXybVC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/damon: missing kdamonds.stop() on skip exit path in
  main()
- [Low] selftests/damon: early exit during sleep bypasses stats None
  skip in main()
--

commit 80977766af7029fa3e3bf29f10e4a8cbb70b5019
Author: Enze Li <lienze@kylinos.cn>

selftests/damon/damos_apply_interval: handle early access_memory exit

This commit skips the damos_apply_interval selftest instead of crashing
with AttributeError when any scheme's stats remain None after
access_memory exits.

> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tool=
s/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb94..0c8b4b7f9b1ea 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -49,6 +49,9 @@ def main():
>              print('stats update failed: %s' % err)
>              exit(1)
>      schemes =3D kdamonds.kdamonds[0].contexts[0].schemes
> +    if any(s.stats is None for s in schemes):
> +        print('scheme stats are not collected; skipping')
> +        exit(_damon_sysfs.ksft_skip)

[Severity: Low]
Should this skip path call kdamonds.stop() before exiting?

Until proc.poll() reaps access_memory, damon_va_target_valid() still sees
the zombie via get_pid_task(), so kdamond can still be sleeping in
kdamond_usleep() when main() exits.  If the next test writes nr_kdamonds
before teardown finishes, damon_sysfs_kdamonds_add_dirs() returns -EBUSY.

Calling kdamonds.stop() synchronously waits for kdamond via
__damon_stop() -> kthread_stop_put() and is a safe no-op if kdamond has
already exited.

>      nr_tried_stats =3D [s.stats.nr_tried for s in schemes]
>      if nr_tried_stats[0] =3D=3D 0 or nr_tried_stats[1] =3D=3D 0:
>          print('scheme(s) are not tried')

[Severity: Low]
Can an early access_memory exit during time.sleep(0.1) still bypass the
s.stats is None check and fail with exit(1)?

If access_memory is alive at the first proc.poll() and exits during the
100 ms sleep, it stays an unreaped zombie until the next iteration.
kdamond remains running and update_schemes_stats() populates s.stats with
nr_tried set to 0, since age=3D[2, 2**64 - 1] needs at least 200 ms.

On the next iteration proc.poll() exits the loop, s.stats is not None, and
the nr_tried =3D=3D 0 check fails the test instead of skipping.  Polling pr=
oc
after time.sleep(0.1) before update_schemes_stats(), or checking
proc.returncode !=3D 0, would catch early exits during the sleep as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208022729.1356=
13-1-lienze@kylinos.cn?part=3D2

