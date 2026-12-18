Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4F54606A32C
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 01:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/oAKKuN
Received: by kanga.kvack.org (Postfix)
	id 311186B0758; Thu, 17 Dec 2026 20:30:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C1AB6B0759; Thu, 17 Dec 2026 20:30:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D71C6B075A; Thu, 17 Dec 2026 20:30:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A88BE6B0758
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:30:49 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9755A1604EF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:30:47 +0000 (UTC)
X-FDA: 85555374534.10.772729F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1396540013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:30:45 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O/oAKKuN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797557446;
	b=Xogm+6m8cjn92SQNXfYT30jGlcnNF3cWHmXXAfoesGqn9iKlLh9NpdthJZKh2bMxzdsHy6
	xyFE5Xes2D2ABhoHWhcm6zVdCjBqRkngZ3Mx+070xgaKSgdDi2DUdAsh4Kl+773jyVbDO3
	cLadlof/tAG+792r5qFUjijt3/2qvVc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797557446;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AxSSg+23OICoB+fCaMo7sbgMbMwgCwFzQtbKZjpQNfM=;
	b=ESQa0iEYNETsVUlCHBJUVg4Zkp6W3I8ZerckHEl0HGH7mWzH1DoRCdKk/TUchgqKO8lK+t
	Z2kc78n1CrFq3jSXjvMg7dAXGKRv6CFljW6HC029dsovqGpA81avgasQIq9cP5ehxB5vze
	g2jU0iyzwA9Nxgf//Xw46rhNpfCBrkE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O/oAKKuN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56A546110C;
	Fri, 18 Dec 2026 01:30:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7A71F000DC;
	Fri, 18 Dec 2026 01:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557445;
	bh=AxSSg+23OICoB+fCaMo7sbgMbMwgCwFzQtbKZjpQNfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/oAKKuNWVevWjv4yZ872w86Zo4BJ7jRNemHML65WIHrl5aN0oH9EnpVCRcDYzJeh
	 ZZzVdUwYbIE6/W4o1DIkhiD9hm2B3ZIJSaWquf93sB8UDIKzJ/AcFqQi71buj6De+J
	 ReivVu+exqtWMgFJLCJ+WVtRqlCEexVTLtPp/ZpNnbetrMZ2vOwxSdtk33jJZVYEfH
	 X/LmXJ+23lg6z6Ex7micePbn4IfNJcMlnDCxqy3uoN4cgdMhX+1OxrFbP/qL0dtMzl
	 uIcrG5rhlMPA2dPba35pig1gcR0Wx3erT4E8uVngeqsR1zQh+ul3maN4vL0V8HKjxu
	 uMMIx/Cxvkr8g==
From: SJ Park <sj@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH] oom: oom patches will be routed through a git tree
Date: Thu, 17 Dec 2026 17:30:31 -0800
Message-ID: <20261218013032.181411-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217153404.454039-1-mhocko@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 1396540013
X-Stat-Signature: o9pqkgsj3pc8s9zhcw3x1nthopsyifmx
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797557445-735768
X-HE-Meta: U2FsdGVkX18zjpWA9LFG1/D+Of6S9qkKIVw1s4bMDvsgvqZDUo5JpgkvYxxl49C/wULCmUo+0dYxfXzvUCTXVreFhqOd5tCXBHRuQabVDAA8vCZ3nJcFEwPazgvGZ0LcS+tM5sIBJcfcBVRgRukHmRv3V8ofGmdWfRoV7EGm0Z+f4/d0QHcI/gOMTuVoUu/EDqg4p0e4ytOP+MNOE2as+uZ8OEqgXS6PS9oSoI++RTH9iOxvEqMrMgV75DXwctrwwsY02FK1FXSQ2QpNYR7wjZobrESC0C3kNB+qasUB06+MNHFXJQVWJ4HWnfNUJt3St9kt21lu7j4+u++56dXWj0PugIsZmiDMCIHH4CrVBmUelNKMKeq9H6GOi5b3Br1FNCJDHRAI6RjdDYQ+QNNL2ws+Bi2QiqKq4W+LvOvykTOiob3izG4cfTsjRE0Y1tatpbGvydj2xMlOO1beyLJCVsHukWTyRDTdNX3WXQ6BnkTMuK5dtfRX+NlMKV9w8tkhmy35LvXsW5ZVhNLPbGUOQEW0YTfffqTJJu/uAvTA+HayMj6PNJK6Q+ZkC8Zy2Q5Zi2cwh0WdDkBKPhc1GD/fdLNGtawuKgb54H8oBiuyLlYP2yFh2wKAxFYDwWF5xSujDuhMBfwwL3BDoE1+HxX2NwSFMwsRgegGz4mR49ami+XNU8BuJaRW/hWXLYKfzIVLD9Iw778ls+OkmOlxqOqyw4Lb/XHkwDr1GyvkXrtGWRqNQuzXn5f0n65HpTEoJ/w2lbQG4ZsQ0KNO1eydKJ9ng95Z4z0RWrUIrP1Xm29Vn4KfkyypOO2rDb4TABl7X5zrl8B8JhwLiVHASNFq5FwB5VYtPDJCKDrbuQtRuFt84wY7YulpqbpQbTJsXw40oOwjfpH3y/nm9JyuZtILjG3ykYUelD5LTijgCDLKdrYng9bJX+I7Wg6OvstHFQSE/QJozmo1vgoOkFQIBqsytN0
 oMoLGs4m
 Qs1ymy1HfM8fl8dhSSR/MudLZ5M7eTxUvQ/ggBPz+T1pufUeZdacnkBu6zqgxFo/5z9bY7Tkc10LPfn31N/S7p6V7Gm9rpX6L1gwVcgWZWUTW6uFGOrVtDFoT+/f0zR5F0ejdL/vmBQ26s8k6V99OV4fgjcDI1C0f8YRvzh+k+noFsVrCTOhRhP7lFQg96URr78LgYugaUNbZ5TtWujuNu7hdg4q5TPnn8uZvojRH2zerWVcd2M4JC6nQg2drXq0mfbSB0ouXCD9nBpMIuod0P7Io0e3N94/t9TJ/296WCfwPLQvfca97pfEZr73+TJYsYbp48etgfGbc/59pPnbdHtv6HKmxU5gjOeQxjqs7WdAwUTRGV3s/rP0pkUir+cQaJVdAnHHTAXds0YSkO9j6iwsRBdfz8F2qoA6K/GUPG8qd8sh0vS/QxFilK9aM++bLIpxmSLui9ezX25w3cUUcIdjyE1FtqHl/WcHpF2Dm958oonDNnrOfPn0ZZD+zl9AHRGpDDGP9447+v+dyRx/AmUBjMfwzOkOraiHW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 16:34:04 +0100 Michal Hocko <mhocko@kernel.org> wrote:

> From: Michal Hocko <mhocko@suse.com>
> 
> related changes (those that are covered by "MEMORY MANAGEMENT - OOM KILLER"
> entries) are maintained through a dedicated git branch in the memch git

s/memch/memcg/ ?

> tree (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next)
> PRs will then be routed through David's mm tree.
> 
> There are not that many changes to warrant a dedicated tree so this will
> piggy back on the memcg tree I have access to already.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

