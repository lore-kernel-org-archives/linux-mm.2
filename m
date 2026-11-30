Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C040D606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 00:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgMe7ZMI
Received: by kanga.kvack.org (Postfix)
	id 3EC406B05B2; Sun, 29 Nov 2026 19:15:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39C726B05B3; Sun, 29 Nov 2026 19:15:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 261D26B05B4; Sun, 29 Nov 2026 19:15:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DF3E16B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:15:46 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6F31B4090F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 00:15:41 +0000 (UTC)
X-FDA: 85489866882.23.8AB9214
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id EA6378000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 00:15:39 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NgMe7ZMI;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795997740;
	b=dKMyBH+Dw5JlJQSp+PYeVieVsJlbangUmh/deM1c05ytpTuM5NEYmMSO8X8Reyw66qOdTo
	Dvj8KGJRV+PqCrkijZzlhOveVhopBRtbWAfWjyvN1jokqZxqW1lQMJhM9rQtdblXmPhEDq
	RHDGZIGB6aDzsD9HsnOekymmbOiLf2c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795997740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=lxhcMhnMfe+7fcTlMzZeIRzD9JihL5zE8EWLY9bkRoY=;
	b=05iBFfMfvaYdnJMExz3k7zfWPGc7vYpk+6hWxtDsicIduiU99pj1ogPBgFeFtwcvzk2bxY
	Z6/aLQ889fszIw/r/j+SqEA5IuMOgqE1a0x3AaDCvby0TFf8iQ3gDAJnZZYTv9AfpwBZ+c
	/BPKf1nLTOIuhv2Qh2F08cNrrcxDFjQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NgMe7ZMI;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF231442C6;
	Mon, 30 Nov 2026 00:15:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49A61F000C1;
	Mon, 30 Nov 2026 00:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997738;
	bh=lxhcMhnMfe+7fcTlMzZeIRzD9JihL5zE8EWLY9bkRoY=;
	h=From:To:Cc:Subject:Date;
	b=NgMe7ZMIUxGjvky1s0c61tQxjwtRp5gHYhdzfO3F8pvE5WELILBjO+5QIQI9E7+CJ
	 GqSyIwrS3jPAz7BYAOBBv84FsDl3RWwfAx7EKyhT2TttSLny0uaMBeNpl3//hYdLl6
	 62TfLU7eDvEZSK78CMRK0N+1IshcyTe2GjGJSaG8tVP9g05+mqw9eYkm/kKBbF+Exq
	 RfocTr1mVbtPjmQqDEyeGC/7X1yDhVetcIJcVvp5CReOWZsYV1qLamz4RZgvS0je5H
	 35zMq38IO5KKWDwVvtLiWtXqyl4kOqCEOpIOPBFlu0SSfMrxdOmnpYVeQvsuSU344a
	 fP9ItlVDGDbbg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH 0/2] mm/damon: improve DAMOS quota region prioritization in attr-only mode
Date: Sun, 29 Nov 2026 16:15:27 -0800
Message-ID: <20261130001530.173703-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: EA6378000B
X-Stat-Signature: nwc15wg8txz6u9ca1jd9j6r4a3d7npdg
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795997739-637933
X-HE-Meta: U2FsdGVkX1+ZsdWeSy9SIbVfxTUNH6ZNeRHMxii9I/ekZsBCwje2MbM/wpZ5mVHlOh6CH+hKVgDnYMMvOO3VSjIZmf8MbytJSPCp19TsOzO8BaiQGHSnVTTvd10hj46kST68QyLREz3aw1VS8of5l5cB4jm3jwYmh1g73zcYHzO6uMBSOD83mSVnHNc3s9cEhWLldb9z+zN0E2KSTUvYW71Ay7bJ/gA1xMILeDszoFIzKCrr19f+/lvB6jOa1U6j0vulTzvchgP963GoCu3PnP30+ogZehxMt16yt2poilxxRUZ2UZ6IjuyUIQNZnsMaEmjEomQ6VpH6lXfkpHPT9xSflv7j3CzE+5p6AA26c7zQbOGYzEQel6GlrFVpU/RyXF1NwaxvzIdRIE6YFSZSfEz1gb1w1iZ1Pe0WdFEICmYYDcj8U4kGe2OlgmpOefvPf1f/6fRFGTdVgpmc+SIgFbfAdmFaxr50z7dNl61vBo/u2C7ev3j+R7EOZhq9l5lRuM+wHUrtd1KIf0u0KvmqKZdTIExlVsz1bSgWSuQrcFLtr5DdLrkrcXCUSOUSTcTCkVoMA1dC1dHzE9tGEF1zdA5fVhGWQxLIligpcClXZFab94RW4Vp9tLXWw/jaTzeA2tsfC+pHbPMIldrguVgA53KHULNQZnqheucTV4mEVFQJv1YbBauWEu/kT5viPOBiNAadhQU9qT79jDGNXuDrpQKceCHx9KHT3XtLGOEYIJnBF/C/F6PeJ/pIEAt+fo/S+fA/kR43j16+6vhG3A81oXIvfcBp4xxQQ/DvAAFO1xd3B5LMfUS1hDp+ZThq7XDTML9zf8Jew6XQzeZedUQ0S2+4yqSQw1hbWQxIsq6reaEgnmucse6+MPQTWViwq9VMGeNZ4JjkBvEFqkslSHuO7SunZcKjwXCHwwy7WmfXQfTKhsaWIrm1+wiTeylmEKrE0d6weWI4DvToTMjACgv
 bTj8sB92
 I9dNPEVtJBR4xgZsiiAr/FsnM5V5ZoBo4ZvLI6DXqaUZA8UrX6Crenkv/gWWsnf/PY193iRm48gdaS+boDpv6nCqpinfVq1oTjFi3H0Hwxhg5oX7GTDo7vyxe0dOoY7LLzDDp64gp+dsReRQB7GLj/NuawxSECBr6O9j2UL7YKj7hNTyEoq/SiTJzz+iwNiS/31iZt6IOjI2DTasC8j6vB1kJl0+PqlseGpxW29+Q60TEAXUxVCvcYykxv1NIg7oAAfqnf6WiKjyP5JkDwaP4gDo+U/1uilboUnQ98TiaCL+EzPhE/BUpzpYx51QS0mK2arOwUFYCVeNcfsTtYkEVUL0QHAkBn7g3/eOlCeOcAkzolCKgB45Pc5ifz+/VciVMreXYGRFNxp4HGbVhXULJcvJPkPbJgY78w2TkITvlPZ9FVrxiWcQjQOxyuQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS quota's region prioritization is not aware of the data attributes
only monitoring mode.  As a result, it becomes useless in the mode.
Improve it to be aware of it and use the attributes monitoring results.

Introduce a core API function for knowing if it is in the mode, via
patch 1.  Update the prioritization score calculation to use the
attributes monitoring results in the mode, via patch 2.

SJ Park (2):
  mm/damon/core: expose damon_has_probe_weights()
  mm/damon/ops-common: use probe hits weighted sum for hotness

 include/linux/damon.h | 1 +
 mm/damon/core.c       | 2 +-
 mm/damon/ops-common.c | 9 +++++++--
 3 files changed, 9 insertions(+), 3 deletions(-)


base-commit: b7ee96f81dbca196a4aed69e280a444e8369dac2
-- 
2.47.3

