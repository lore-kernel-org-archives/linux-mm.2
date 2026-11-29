Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 652D7606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIQXSn2S
Received: by kanga.kvack.org (Postfix)
	id D11C66B05BF; Sun, 29 Nov 2026 14:02:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC2CF6B05C0; Sun, 29 Nov 2026 14:02:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFF236B05C1; Sun, 29 Nov 2026 14:02:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9EA3F6B05BF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:02:04 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3018C1408D3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:04 +0000 (UTC)
X-FDA: 85489076568.28.3AE7D22
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8F7FE1C0004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lIQXSn2S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795978922;
	b=HeN29Ex9SIs9LqU7SnD9UAJWDgXY8QDZ/OE9D/q2BW5XfHvty97fy1S5RDKO+MyKYtCtoZ
	8vXqtMANYBcBOsCdW4VtwKZ+K1x7y4c1I1eBB+Fq/94glKHYF4iR3LvgqMLuBzJ64uJI/X
	QnkbLXpjSMjKyfkAHCxwMFKlZxMv9bo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795978922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kX8rFZPLvCSokm18muNDFkpILHAhDvwwDSOtmUzFVm8=;
	b=zksfFG+ubgAyCoppD8LbhxJMRR5KQiX3XGSj7rKjUGUnthH56ebPk7Gz9c50yeQ3qZo/2R
	n3QjsaM2Njf/PjUaFGro8M9dJO0B4Ct1oiq4DCfsbUFVemLuAs+md/vSBfkBNhHYiTgo6S
	BY70/choa7Zmo0bO/M1ry/R/YZQS5w8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lIQXSn2S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2DB0661885;
	Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30971F0089A;
	Sun, 29 Nov 2026 19:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978921;
	bh=kX8rFZPLvCSokm18muNDFkpILHAhDvwwDSOtmUzFVm8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lIQXSn2Sxd3TlWgS8OUbgm5y7+mlFTzcqPfYcbp1UG2Qq2X5EHwEZQYz0pgAb14YO
	 o17aG/sxlO0p/K3AOwx1Ql4L4cUEPkmMhfZlasCRTn1lwVpbb8fZX4RRZ1sI6YY+oQ
	 K+KFQ6i/dftuMgxuCpk8J1i8Q4ByM9hEW5xQghp2W5fb4B7Zil/xlWgpfVpwsELEQB
	 aakYBO8wdXu0S3wlAMTuBQ101DKfq3M7KvDPlE2GR/3nsf7Dak+ZjvQXULO+RZAC/w
	 8ZE/DppiIfRg/oE7wPfkMQROe7DlTkwmbDAeAJxhW1n3PmdpR3eU0BqsHPVOMrEdU4
	 IE/4gMBNYI4ng==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>
Subject: [PATCH 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name type and array
Date: Sun, 29 Nov 2026 11:01:48 -0800
Message-ID: <20261129190152.89889-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190152.89889-1-sj@kernel.org>
References: <20261129190152.89889-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8F7FE1C0004
X-Stat-Signature: x5trgzmtqud8cerktcbe4beraaerqcug
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795978922-204626
X-HE-Meta: U2FsdGVkX19KopQ+HiRV2bhrkiRfnS4Rug2D8nP+iGwSxWxBEel6hcf3GBYQPpX7aPWjOAXnuGg1bgASk9xa78OoyjjPU80yR2CI5omUoS3KwyqThRTyvV1R6OWNioiTO/BvlmJ4EWGX/2rgRK46KvIHta6bzAtsP1ajpvoizCTYEgG0ttg9rl3mlhYhxSjFY8b+W/SlS9I500IllmG7wYkCQgxRZOM0p51aDMNJLr0FsugoKPDzUm/17pVYYeAJgDqvZJjgLjcucKMAJL5aWK4cPS1VDJlghOh0W/PpyNfoFsznZj1DJDZ+Wq1lqs3OrkSczeHIitnM/RZVFc21zFYBI+eg5Nm3Bek1V/DVqPCfLn/ScAvJu239gUp5J1l3fG/sR2M1Q87goQnHBZpkY2n7el8UBKUc+Gbf5jfTH3sxroUwnsA+ffh0LBuKEwEBiQLN4cKak239d5Uh1sOczhY183u541jwvV2hO5rDZQxTaVVI9Vm1KONopens3yc07aSHmBPOmYcNVAuO4dsymJpjoiMAWG0opiN6D2SVh6Mqzx5ENVaW3Cw3bR3yjNgTGtq8xCs93CQDxWL/IwbLtiga4t7tJOXd5j5I+wO3gaMp8zsdwiuhCKqpVGdF7HEvcQvHCMm4kxbd1l++GUBXajDmQkOkiaXH2riWTRWztwKZg3PEUItbqZwh065NcTcz+OhvZbXoX/8ZfQKNYm616NJwZdiyobClYRKZ4IIRI8uoHhpSKHVSlvjhE3u64SukK9iiQyA4xwgluBFu6ifNdgB3xFXqQ/GuiU6endnZf/JBx1iwjSCAvsP/mN/WiLErbPXZoDBJ4cPk8AZ0OCC82YNyD67S3/SIX5szqV+ub1qNehVuI5Iep08shrPHjBrtT087BXRSY1gbbY3E5gp3O4Py0kEojVXu9qAeAdTB49EhkBmPxeAfpbmQpe9yaV092Xocyz84oyvASg6LLxR
 7DOCAy9i
 h4lrA/q42U2b5EkEloFyovoHueUm/yD1ck7PrVfveUVmopw9qDm9hsl1m8kqHmp/WCIiqTIlQMrA9asOCdZixYT+NuySlsq5cDaca0BjfS5/c08p/XDupKmF/v2WjORsw51S3IXKm2CEO5FAh4dy/T6ulbBdWnJjtKXWEHUZF+qE+F6qdP3JgCrY9rwiK6wD5/9MqjtwHPcVV82xrQcs68ASi6URptboYNfQn4hBqnpdRQkg4dUn/+VEbDykUVbwZppfAGSi8C7JC1A80nAzGujsi6FM5v3TMonCr3O9b2cW2Fit5PnTcpvv6FDyB4FRcZAhkG3hzvaDeY8zjqyvC9mffruq/oL0v6w511PslNMGFqlsGoe6rXxvA6gAn8WWm1scoA97a19pBEjC/80Qbf39KFuceNwTUthpKDafp9Q3tcN0O+tGxaN2iFwbcogXvSg1vMz8zlTX0yBpFWAAbRbbyqkx1a1CCiQbF5/klaMs1pMK6XCdyK4GOO1j4uYiyrnPcYlHtDrdUo7QWFg8b4EkJWfBiCK2Z3AWtvGsQTFDBso750TmgORhZru33MvQWYX9T3T3TtYRpW+mBb8b9JBAy2Qh7kJIKh1o0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Define a new struct for kdamond state file user input handling.  The
struct explains what user inputs are for what kdamond commands.  Define
an array of the structs for all existing inputs.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 0049aac6ab97..c76063b703a4 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2254,6 +2254,54 @@ static const char * const damon_sysfs_cmd_strs[] = {
 	"update_tuned_intervals",
 };
 
+struct damon_sysfs_cmd_name {
+	enum damon_sysfs_cmd cmd;
+	char *name;
+};
+
+static const struct damon_sysfs_cmd_name damon_sysfs_cmd_names[] = {
+	{
+		.cmd = DAMON_SYSFS_CMD_ON,
+		.name = "on",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_OFF,
+		.name = "off",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_COMMIT,
+		.name = "commit",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_COMMIT_SCHEMES_QUOTA_GOALS,
+		.name = "commit_schemes_quota_goals",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_STATS,
+		.name = "update_schemes_stats",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_TRIED_BYTES,
+		.name = "update_schemes_tried_bytes",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_TRIED_REGIONS,
+		.name = "update_schemes_tried_regions",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_CLEAR_SCHEMES_TRIED_REGIONS,
+		.name = "clear_schemes_tried_regions",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_EFFECTIVE_QUOTAS,
+		.name = "update_schemes_effective_quotas",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_TUNED_INTERVALS,
+		.name = "update_tuned_intervals",
+	},
+};
+
 static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 		char *buf)
 {
-- 
2.47.3

